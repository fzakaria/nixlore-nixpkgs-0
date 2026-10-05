From: "66-firebat" <66-firebat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nodejs_22
Date: Mon, 05 Oct 2026 02:08:01 +0000
Message-ID: <565667.c5986894487@nixpkgs.nixlore.dev>
In-Reply-To: <565667@nixpkgs.nixlore.dev>
References: <565667@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/565667#issuecomment-5986894487
X-GitHub-Login: 66-firebat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> ## aarch64-darwin datapoint, and a correction on the root cause: it is the cc-wrapper leaf frame pointer, not `zerocallusedregs`
>
> Thanks [@aduh95](https://github.com/aduh95) for following up, and [@66-firebat](https://github.com/66-firebat) for the original report — this reproduces identically on macOS arm64. I ran controlled experiments, and my conclusion differs from the diagnosis in the original report, so I'm adding it here.
> ### 1. Same failure on aarch64-darwin
>
> `@deepseek-ai/dsh@0.2.0-rc.2` aborts during boot on nixpkgs-built Node (fatal, not a degraded warning):
>
> ```
> dsh: fatal uncaught exception: Error: dsh: host preparation failed:
> node-addon-require-builtin unsupported: Unsupported/no-getter
> (arm64 getter is not optional-bti-ldr-x0-this-imm-ret)
> ```
>
> Controlled comparison — **same addon, same Node version, same machine**:
> Node 	Channel 	`requireBuiltin('internal/modules/esm/loader')`
> v26.9.0 	nixpkgs build 	`Unsupported/no-getter`
> v26.9.0 	nodejs.org official prebuilt 	succeeds — `parsed offset=0x1c8 pattern=ldr-x0-[this-imm]-ret`
>
> `platform`, `arch`, `napi-v9`, `embedder_fields=40`, `realm_slot=38` and the V8 fingerprint (`14.6.202.34-node.32`) are **identical** in both runs; only the getter's machine code differs. All eight nixpkgs-built Node versions on this machine fail (`v24.18.0` through `v26.9.0`), so this is not version-specific.
> ### 2. Correction: `zerocallusedregs` is not the cause
>
> I reduced the getter to a minimal C function (`return r->handle;`, offset `0x1c8` to match the real one) and compiled it with clang `-O2 -target arm64-apple-macos11`, varying one flag at a time:
> Flags 	Generated getter 	Reproduces the failure?
> `-O2` (baseline) 	`ldr x0,[x0,#0x1c8]` ; `ret` 	no
> `-O2 -fzero-call-used-regs=used-gpr` 	`ldr x0,[x0,#0x1c8]` ; `ret` 	**no — unchanged**
> `-O2 -mno-omit-leaf-frame-pointer` 	`stp x29,x30,[sp,#-16]!` ; `mov x29,sp` ; `ldr x0,[x0,#0x1c8]` ; `ldp x29,x30,[sp],#16` ; `ret` 	**yes — exact match**
> `-O2 -momit-leaf-frame-pointer` 	`ldr x0,[x0,#0x1c8]` ; `ret` 	no — back to the official shape
>
> The third row emits the byte sequence `fd 7b bf a9 fd 03 00 91 00 e4 40 f9 fd 7b c1 a8`, which is **byte-for-byte identical** to what the addon actually reads on nixpkgs Node (`NARB_TRACE=1` → `getter bytes`). The official build reads `00 e4 40 f9 c0 03 5f d6` instead.
>
> So I expect `hardeningDisable = [ "zerocallusedregs" ]` **not** to fix this, and [@aduh95](https://github.com/aduh95)'s suggested test would most likely still fail after a full Node rebuild. Anyone with a Nix store can check this in seconds without a build, using the two `clang -S` commands in §6.
> ### 3. Where the flag comes from, and why it should not be changed globally
>
> `pkgs/build-support/cc-wrapper/default.nix` (lines ~889–914) appends the frame-pointer flags to every package's cflags:
>
> enable_fp = !targetPlatform.isx86_32 && !targetPlatform.isS390;
> enable_leaf_fp = !isFlang && enable_fp && (
>   targetPlatform.isx86_64 || targetPlatform.isAarch64 || ...);
> # -> echo "-fno-omit-frame-pointer -mno-omit-leaf-frame-pointer" >> $out/nix-support/cc-cflags-before
>
> This is a deliberate, cross-platform default, and the comments in that block document _why_ the exemptions exist (x86_32 has too few general-purpose registers; s390 fails to build glibc). That matches [@66-firebat](https://github.com/66-firebat)'s observation of a huge blast radius, and it means **reverting the default for one consumer is not a reasonable trade** — leaf frame pointers are an intentional debugging/observability win.
> ### 4. Suggested direction: a narrow opt-out, not a default change
>
> The underlying issue is that `node-addon-require-builtin` decodes **raw machine code** of a V8 private getter and only accepts one arm64 shape (`bti-c-ldr-x0-[this-imm]-ret`). Leaf frame pointers add a prologue/epilogue to that getter in _every_ aarch64/x86_64 build, so any package doing this kind of introspection hits the same wall.
>
> Two options, in my preferred order:
>
>     1. **Documentation (cheapest, my preference).** Note in the Node.js section that nixpkgs-built Node enables leaf frame pointers on aarch64/x86_64, and therefore does not work with packages that introspect V8 internals via machine-code pattern matching; point users at a nodejs.org build for those. This alone would stop the next person from walking the same multi-hour dead end.
>
>     2. **Optional per-package override** — rebuild Node only:
>        nodejs.overrideAttrs { NIX_CFLAGS_COMPILE = "-fomit-frame-pointer -momit-leaf-frame-pointer"; }
>
>
>
>
>
>
>
>
>
>        This avoids the ffmpeg/blender rebuild cascade [@66-firebat](https://github.com/66-firebat) ran into, because it touches only Node. Whether that belongs in the tree is a maintainer call; I'm not presupposing an answer.
>
>
> ### 5. Environment
>
>     * `aarch64-darwin`, nixpkgs Node `v26.9.0` (`/nix/store/ldlxjaf3lbcwz5gpdjandp726i2s1mr0-nodejs-26.9.0`)
>
>     * `node-addon-require-builtin@0.1.6` (darwin-arm64 prebuilt), `@deepseek-ai/dsh@0.2.0-rc.2`
>
>     * Upstream reports of the same root cause (dsh discussions): [#113](https://github.com/deepseek-ai/deepseek-harness/discussions/113), [#690](https://github.com/deepseek-ai/deepseek-harness/discussions/690), [#752](https://github.com/deepseek-ai/deepseek-harness/discussions/752)
>
>
> ### 6. Commands to verify
>
> # 1) Official Node succeeds, nixpkgs Node fails (same version)
> $ NARB_TRACE=1 node -e "require('node-addon-require-builtin').requireBuiltin('internal/modules/esm/loader')"
>
> # 2) Rule out zerocallusedregs — compare getter codegen
> $ printf 'struct Realm{char pad[0x1c8];void*h;};\n__attribute__((noinline)) void*g(struct Realm*r){return r->h;}\n' > z.c
> $ clang -O2 -fzero-call-used-regs=used-gpr -S -o - z.c | sed -n '/_g:/,/ret/p'
> $ clang -O2 -mno-omit-leaf-frame-pointer      -S -o - z.c | sed -n '/_g:/,/ret/p'
>
> # 3) Optional: verify the override rebuilds only Node
> $ "$(nix-build -E '(import <nixpkgs> {}).nodejs-slim.overrideAttrs {
>     NIX_CFLAGS_COMPILE = "-fomit-frame-pointer -momit-leaf-frame-pointer";
>   }')/bin/node" -e 'require("node-addon-require-builtin").requireBuiltin("fs")'
>
> ## Evidence
> ### Environment
>
> ```
> uname          : Darwin arm64
> node (PATH)    : /run/current-system/sw/bin/node -> /nix/store/ldlxjaf3lbcwz5gpdjandp726i2s1mr0-nodejs-26.9.0/bin/node
> node version   : v26.9.0
> addon path     : /Users/lunaticabs/code/agent-ticketing/.npm-cache/_npx/1e7f6d9597241db0/node_modules/node-addon-require-builtin
> addon version  : 0.1.6
> dsh version    : 0.2.0-rc.2
> official node  : /tmp/node-v26.9.0-darwin-arm64/bin/node -> v26.9.0
> ```
>
> ### Minimal reproduction
>
> NARB_TRACE=1 node -e "require('node-addon-require-builtin').requireBuiltin('internal/modules/esm/loader')"
>
> ### Control A: nixpkgs-built Node (fails)
>
> ```
> RESULT: FAIL (Unsupported/no-getter)
> ```
>
> ### Control B: nodejs.org official prebuilt Node, same version (succeeds)
>
> ```
> RESULT: OK
> ```
>
> ### Machine-code difference (excerpt from NARB_TRACE)
>
> ```
> --- nixpkgs Node ---
> [NARB::TRACE] native runtime fingerprint: Node 26.9.0, V8 14.6.202.34-node.32
> [NARB::TRACE] getter bytes: fd 7b bf a9 fd 03 00 91 00 e4 40 f9 fd 7b c1 a8
> [NARB::TRACE] parsing getter offset from machine code
> probe threw: Unsupported/no-getter
> 
> --- official Node ---
> [NARB::TRACE] native runtime fingerprint: Node 26.9.0, V8 14.6.202.34-node.32
> [NARB::TRACE] getter bytes: 00 e4 40 f9 c0 03 5f d6 f6 57 bd a9 f4 4f 01 a9
> [NARB::TRACE] parsing getter offset from machine code
> [NARB::TRACE] parsed offset=0x1c8 pattern=darwin-arm64 ldr-x0-[this-imm]-ret
> ```
>
> ### Root cause: the nixpkgs cc-wrapper forces leaf frame pointers
>
> nixpkgs' `cc-wrapper` appends the following cflags to every aarch64/x86_64 build (`pkgs/build-support/cc-wrapper/default.nix:889-914`):
>
> ```
> -fno-omit-frame-pointer -mno-omit-leaf-frame-pointer
> ```
>
> Minimal C reproduction (getter = `return r->handle;`, clang -O2 -target arm64-apple-macos11):
>
> ```
> --- clang -O2 (baseline)
>         ldr     x0, [x0, #456]
>         ret
> --- clang -O2 -fzero-call-used-regs=used-gpr
>         ldr     x0, [x0, #456]
>         ret
> --- clang -O2 -mno-omit-leaf-frame-pointer
>         stp     x29, x30, [sp, #-16]!           ; 16-byte Folded Spill
>         mov     x29, sp
>         ldr     x0, [x0, #456]
>         ldp     x29, x30, [sp], #16             ; 16-byte Folded Reload
>         ret
> --- clang -O2 -momit-leaf-frame-pointer
>         ldr     x0, [x0, #456]
>         ret
> ```
>
> Conclusion: the byte sequence produced by `-mno-omit-leaf-frame-pointer` matches the `getter bytes` observed on nixpkgs Node byte-for-byte, while `-fzero-call-used-regs=used-gpr` (zerocallusedregs) does **not** change the codegen.
> ### Other installed nixpkgs Node versions (all fail, so this is not version-specific)
>
> ```
> v24.19.0     RESULT: FAIL (Unsupported/no-getter)
> v24.18.1     RESULT: FAIL (Unsupported/no-getter)
> v24.18.0     RESULT: FAIL (Unsupported/no-getter)
> v26.5.0      RESULT: FAIL (Unsupported/no-getter)
> v24.20.0     RESULT: FAIL (Unsupported/no-getter)
> v26.5.1      RESULT: FAIL (Unsupported/no-getter)
> v26.9.0      RESULT: FAIL (Unsupported/no-getter)
> v26.8.1      RESULT: FAIL (Unsupported/no-getter)
> ```
use node packages by the official node binary maintainers, not the nix one...
