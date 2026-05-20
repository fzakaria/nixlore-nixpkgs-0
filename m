From: "cascornelissen" <cascornelissen@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: opencode: bun segfaults in wsl2
Date: Wed, 20 May 2026 22:55:23 +0000
Message-ID: <520383.c4503306757@nixpkgs.nixlore.dev>
In-Reply-To: <520383@nixpkgs.nixlore.dev>
References: <520383@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/520383#issuecomment-4503306757
X-GitHub-Login: cascornelissen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Not sure what you mean, didn't I do that in https://github.com/NixOS/nixpkgs/issues/520383#issuecomment-4502601971?

For the record, Claude thinks it found something, but this is above my level of experience with Nix and/or compiling Bun 😅
nixpkgs' `bun` derivation runs `autoPatchelfHook` on the upstream `bun-linux-x64` binary. bun uses that on-disk binary as a template when producing `bun build --compile` standalones, so the patchelf-induced offset shifts propagate into every compiled output. The resulting standalones segfault in `ld-linux`'s relocation phase. opencode (#520383) is the visible symptom, but anything that calls `bun build --compile` is affected.

## Repro (no opencode needed)
```sh
echo 'console.log("hi", Bun.version)' > /tmp/hi.ts
bun build --compile /tmp/hi.ts --outfile /tmp/hi   # nixpkgs bun-1.3.13
/tmp/hi   # Segmentation fault (exit 139)
```
Same command with the **upstream** `bun-linux-x64` binary (downloaded from the oven-sh/bun release zip, byte-identical to what nixpkgs starts from) on the same host produces a standalone that runs cleanly. Tested upstream 1.3.5 → 1.3.14 — all fine.

## Isolating patchelf as the cause

| bun source | bun runs? | `--compile` output runs? |
|---|---|---|
| upstream, untouched | ✅ | ✅ |
| upstream + `patchelf --set-interpreter <nix-glibc>` only | ✅ | ❌ SIGSEGV |
| upstream + `--set-interpreter` *and* `--set-rpath` | ❌ | n/a |
| **nixpkgs `bun-1.3.13`** (autoPatchelfHook) | ✅ | ❌ SIGSEGV |

`--set-interpreter` alone is sufficient to break the output (the nix-store interp path is ~85 chars vs upstream's 26, so patchelf has to shift file offsets to fit). This is **not** the same as #510446 / #511533 — that fix ("drop `--set-rpath`") will not fix this.

## Crash site

gdb backtrace of any broken standalone:
```
#0 memmove                          in ld-linux-x86-64.so.2
#1 _dl_relocate_object_no_relro     in ld-linux-x86-64.so.2
#2 _dl_relocate_object              ...
#3 dl_main / _dl_sysdep_start / _dl_start / _start
```
i.e. SIGSEGV inside the dynamic loader applying ELF relocations, before any user code runs.

## Possible fix direction

Stop modifying bun's on-disk bytes. A `buildFHSEnv` wrapper around the untouched upstream binary works for me locally (verified: `bun --version`, `bun build --compile`, and a full `opencode` rebuild all succeed). But that approach produces `--compile` outputs that reference `/lib64/ld-linux-x86-64.so.2`, so they only run on hosts with an FHS-compatible `/lib64` — fine on NixOS-WSL, regression on vanilla NixOS. A complete fix probably needs an upstream-bun change (env var to override `--compile`'s self-binary lookup) so a thin `ld.so` wrapper becomes viable; I'll file that separately.

Happy to share the proof-of-concept override if useful.

## System

- nixpkgs-unstable (locked rev `1b31087`-era)
- NixOS 25.11 on WSL2, kernel `6.6.87.2-microsoft-standard-WSL2`
- glibc-2.42, x86_64 with AVX2

## Related

- #520383 — opencode segfault (visible symptom)
- #510446 / #511533 — superficially similar patchelf-on-JS-bundle bug, but different failure mode and not a duplicate (see table above)
- #519796 — `bun: 1.3.13 → 1.3.14` (won't fix this; upstream 1.3.14 is fine, problem is in the derivation)
