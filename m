From: "sun617" <sun617@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: deepseek-harness: no usable Linux sandbox runner, so every confined bash call fails with SANDBOX_UNAVAILABLE
Date: Sun, 18 Oct 2026 03:14:18 +0000
Message-ID: <575476@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/575476
X-GitHub-Login: sun617
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Nixpkgs version

- Unstable (26.11), tested at `55bfb4d7437bd4e09ab7cba58a43bd68eb310044` (`deepseek-harness` 0.2.0-rc.2) and re-checked against current `master` (0.2.1-alpha.3), which still has the same shape.

## Describe the bug

The source-built `deepseek-harness` ships **no usable Linux sandbox runner**. `dsh`'s sandbox seam is fail-closed: with no runner, every `bash` tool call (and every other confined tool execution) aborts before the command runs:
```
sandbox mode "workspace-write" is requested but no sandbox backend is usable on this host;
refusing to run the command unconfined. Install bubblewrap or run a Landlock-enforcing kernel
(Linux), ensure sandbox-exec is usable (macOS), or ensure the ACL restricted-token runner can
start (Windows) — otherwise switch the consumer to danger-full-access.
```
This is the default experience: `workspace-write` is the shipped permission preset, so the agent's shell is unusable out of the box and users are pushed toward `danger-full-access` (fully unconfined) to get anything done.

## Steps to reproduce

1. `nix build github:NixOS/nixpkgs/master#deepseek-harness`
2. Inspect the packaged native payload:
   ```
   $ ls -R result/libexec/dsh/native/system/packages/linux-x64/bin
   result/libexec/dsh/native/system/packages/linux-x64/bin:
   glibc

   result/libexec/dsh/native/system/packages/linux-x64/bin/glibc:
   system.node
   ```
   There is no `landlock-run`, and no `musl/system.node`.
3. `result/bin/dsh --profile web`, then in the web UI ask the agent to run any shell command under the default (`workspace-write`) permission preset.
4. The `bash` tool result is the `SANDBOX_UNAVAILABLE` error quoted above; no process is ever spawned.

## Minimal reproducer
```nix
{
  inputs.nixpkgs.url = "github:NixOS/nixpkgs/55bfb4d7437bd4e09ab7cba58a43bd68eb310044";

  outputs =
    { nixpkgs, ... }:
    let
      system = "x86_64-linux";
      pkgs = nixpkgs.legacyPackages.${system};
    in
    {
      packages.${system}.default = pkgs.deepseek-harness;
    };
}
```
`nix build` it and check `ls result/libexec/dsh/native/system/packages/linux-x64/bin/` — the launcher the sandbox probes for is absent; `result/bin/dsh` has no `bwrap` on its `PATH` either.

## Expected behaviour

`dsh` should have at least one Linux confinement backend available, as the npm-distributed artifacts do — either `bwrap` on the wrapper `PATH`, or the Landlock launcher binary — so that confined shell execution works. (If the sandbox is intentionally unsupported in the source build, the failure should at least be documented on the package, since it disables the product's default tool path.)

## Relevant log output

The error is produced by the sandbox seam (`SANDBOX_UNAVAILABLE`, `packages/sandbox/sandbox/src/index.ts`) and surfaced by `dsh-bash-sandbox`:
```
sandbox mode "workspace-write" is requested but no sandbox backend is usable on this host;
refusing to run the command unconfined. …
```
Runner chain: Linux probes `bwrap` first, then the Landlock launcher (`packages/sandbox/sandbox-local/src/index.ts`, `PLATFORM_CHAINS`/`chainVerdict`). Both probes fail here:
```
$ command -v bwrap
(none)

$ ls result/libexec/dsh/native/system/packages/linux-x64/bin
glibc

$ ls result/libexec/dsh/native/system/packages/linux-x64/bin/glibc
system.node
```
Upstream's own packager docs warn about exactly this (`native/system/scripts/verify-launcher-binary.mjs`): without its prepack gate, a checkout that never ran `pnpm run build:native` ships an EMPTY platform package — "the binary's absence surfacing only at runtime as a failed probe on every consumer".

## Additional context

### Root cause

The repo's root `package.json` defines `build:native-system` as `tsx native/system/scripts/build.ts --host-addon-only`, and the top-level build script (`scripts/build.ts`) invokes it. That flag exists for packagers and **skips non-Node-API payloads**, i.e. exactly `bin/landlock-run` (declared `kind: static-musl` in `native/system/packages/linux-x64/prebuilds.json`).

The npm artifacts don't have this problem because the published platform package ships the launcher:
```
$ curl -sL https://registry.npmjs.org/@deepseek-ai/node-addon-system-linux-x64/-/node-addon-system-linux-x64-0.1.2.tgz | tar tzf -
package/bin/landlock-run
package/LICENSE
package/package.json
package/prebuilds.json
package/bin/glibc/system.node
package/bin/musl/system.node
```
That is why the npm-tarball inits don't hit this: #552467's test plan says it "probes Landlock enforcement" (the tarball carries the binary), and #553134 additionally puts `bubblewrap` on the wrapper `PATH` for Linux. Both are still open; the merged recipe (#571214, then #573598 and #574341) is source-built and drops the launcher.

The `passthru.tests.web-boot` test only boots the web profile and greps for `<!doctype html>`, so nixpkgs CI stays green while the product's default tool path is broken.

### Suggested fixes (both verified on this host)

Both fixes were validated on `x86_64-linux`, Linux 7.2.10, LSM list `capability,landlock,yama,bpf,ima`:

1. **Put `bubblewrap` on the wrapper `PATH`** (the upstream error text names it first) — same approach as #553134:
   ```nix
   makeBinaryWrapper ${nodejs_24}/bin/node $out/bin/dsh \
     --prefix PATH : ${lib.makeBinPath [ pnpm_11 bubblewrap ]} \
     --add-flags "--expose-internals $out/libexec/dsh/apps/cli/lib/bin.js"
   ```
   The first rung's probe is `bwrap --ro-bind / / --dev /dev --unshare-pid --proc /proc --die-with-parent -- true`, which exits 0 here.

2. **Ship the Landlock launcher**, either by running `native/system/scripts/build.ts` without `--host-addon-only` (needs `musl-gcc`), or by installing `bin/landlock-run` from the matching `@deepseek-ai/node-addon-system-<platform>-<arch>` npm tarball. The npm binary runs here and probes cleanly:
   ```
   $ ./package/bin/landlock-run --probe
   landlock: fully enforced
   ```
Either one fixes the default sandbox path without changing the rest of the recipe.

/cc maintainers from `meta.maintainers`: @Dietr1ch @tlvince

---
GitHub: https://github.com/NixOS/nixpkgs/issues/575476
