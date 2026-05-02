From: "81reap" <81reap@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] release-cuda: add cudaCapabilities argument
Date: Sat, 02 May 2026 18:17:14 +0000
Message-ID: <515928@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/515928
X-GitHub-Login: 81reap
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Jetson devices need their own CUDA capabilities, so the default jobset cannot build packages for them. With this argument, Hydra can declare a separate jobset for each device.

A Jetson Orin jobset needs three arguments, because release-lib takes the job names from the system that evaluates them:
```nix
system = "aarch64-linux";
supportedSystems = [ "aarch64-linux" ];
cudaCapabilities = [ "8.7" ];
```
Assisted-by: Claude Opus 5.5

## on master
```bash
$ nix-instantiate pkgs/top-level/release-cuda.nix -A cudaPackages.saxpy.x86_64-linux
warning: you did not specify '--add-root'; the result might be removed by the garbage collector
/nix/store/x4x61fsafndhv396h2pspsg2s81caqc5-cuda13.4-saxpy-0-unstable-2023-07-11.drv

$ nix-instantiate pkgs/top-level/release-cuda.nix -A cudaPackages.saxpy.aarch64-linux --argstr system aarch64-linux --arg supportedSystems '[ "aarch64-linux" ]' --arg cudaCapabilities '[ "8.7" ]'
warning: you did not specify '--add-root'; the result might be removed by the garbage collector
/nix/store/zb36jmz9468k1rh30lrskgbny13989gj-cuda13.4-saxpy-0-unstable-2023-07-11.drv

$ nix-instantiate -A cudaPackages.saxpy --argstr system aarch64-linux --arg config '{ allowUnfree = true; cudaSupport = true; cudaCapabilities = [ "8.7" ]; }'
warning: you did not specify '--add-root'; the result might be removed by the garbage collector
/nix/store/mgsc45rqygriinbzz7kg27ghjmm0ra0m-cuda13.4-saxpy-0-unstable-2023-07-11.drv
```
## on this branch
```bash
$ nix-instantiate pkgs/top-level/release-cuda.nix -A cudaPackages.saxpy.x86_64-linux
warning: you did not specify '--add-root'; the result might be removed by the garbage collector
/nix/store/x4x61fsafndhv396h2pspsg2s81caqc5-cuda13.4-saxpy-0-unstable-2023-07-11.drv

$ nix-instantiate pkgs/top-level/release-cuda.nix -A cudaPackages.saxpy.aarch64-linux --argstr system aarch64-linux --arg supportedSystems '[ "aarch64-linux" ]' --arg cudaCapabilities '[ "8.7" ]'
warning: you did not specify '--add-root'; the result might be removed by the garbage collector
/nix/store/mgsc45rqygriinbzz7kg27ghjmm0ra0m-cuda13.4-saxpy-0-unstable-2023-07-11.drv

$ nix-instantiate -A cudaPackages.saxpy --argstr system aarch64-linux --arg config '{ allowUnfree = true; cudaSupport = true; cudaCapabilities = [ "8.7" ]; }'
warning: you did not specify '--add-root'; the result might be removed by the garbage collector
/nix/store/mgsc45rqygriinbzz7kg27ghjmm0ra0m-cuda13.4-saxpy-0-unstable-2023-07-11.drv
```
## Things done

- Built on platform:
  - [ ] x86_64-linux
  - [x] aarch64-linux (via qemu)
```bash
$ nix-build pkgs/top-level/release-cuda.nix -A cudaPackages.saxpy.aarch64-linux --argstr system aarch64-linux --arg supportedSystems '[ "aarch64-linux" ]' --arg cudaCapabilities '[ "8.7" ]' --no-out-link
/nix/store/d60bpq999b7hlzik6svqc08jv94yzbd7-cuda13.4-saxpy-0-unstable-2023-07-11
```
  - [ ] x86_64-darwin
  - [ ] aarch64-darwin

- Tested, as applicable:
  - [x] Basic functionality of all binary files, usually in `./result/bin/`.
```bash
$ nix run nixpkgs#nix-eval-jobs -- --force-recurse --workers 6 --max-memory-size 4096 --argstr system aarch64-linux --arg supportedSystems '[ "aarch64-linux" ]' --arg cudaCapabilities '[ "8.7" ]' pkgs/top-level/release-cuda.nix 2>/dev/null | nix run nixpkgs#jq -- -s '{ jobs: length, evaluated: map(select(.drvPath)) | length, failed: map(select(.error)) | length }'
{
  "jobs": 972,
  "evaluated": 734,
  "failed": 238
}

$ NIXPKGS_ALLOW_UNFREE=1 nix shell --impure nixpkgs#cudaPackages.cuda_cuobjdump -c cuobjdump --list-elf /nix/store/d60bpq999b7hlzik6svqc08jv94yzbd7-c
uda13.4-saxpy-0-unstable-2023-07-11/bin/saxpy
ELF file    1: saxpy.1.sm_87.cubin
```
  - [x] Ran `nixpkgs-review` on this PR. See [nixpkgs-review usage].
```bash
$ nix run nixpkgs#nixpkgs-review -- rev HEAD --no-shell --print-result
$ git -c fetch.prune=false fetch --no-tags --force https://github.com/NixOS/nixpkgs master:refs/nixpkgs-review/0
remote: Enumerating objects: 61, done.
remote: Counting objects: 100% (51/51), done.
remote: Compressing objects: 100% (18/18), done.
remote: Total 31 (delta 25), reused 18 (delta 12), pack-reused 0 (from 0)
Unpacking objects: 100% (31/31), 4.28 KiB | 877.00 KiB/s, done.
From github.com:NixOS/nixpkgs
   a7fae8fcf6be..c24da8b1d51f  master     -> refs/nixpkgs-review/0
$ git worktree prune
$ git worktree add /home/reap/.cache/nixpkgs-review/rev-4502f163416089731c099be6e22b37585c2e98a3-1/nixpkgs c24da8b1d51f447e8faedcb5cb823b3f84346a60
Preparing worktree (detached HEAD c24da8b1d51f)
Updating files: 100% (55574/55574), done.
HEAD is now at c24da8b1d51f intelli-shell: 3.4.7 -> 3.4.8 (#586544)
Local evaluation for computing rebuilds
$ nix-eval-jobs --workers 10 --max-memory-size 2048 --no-instantiate --extra-experimental-features nix-command --option lint-url-literals fatal --nix-path 'nixpkgs=/home/reap/.cache/nixpkgs-review/rev-4502f163416089731c099be6e22b37585c2e98a3-1/nixpkgs nixpkgs-overlays=/tmp/tmp4lcmh1r_' --no-allow-import-from-derivation --expr 'import /nix/store/b7rfi1arp9w69jjh7kfljf5q35jzwn1n-nixpkgs-review-4.0.0/lib/python3.14/site-packages/nixpkgs_review/nix/listPackages.nix { systems = builtins.fromJSON '"'"''"'"'["x86_64-linux"]'"'"''"'"'; pkgs = null; }'
$ git merge --no-ff --no-edit --no-gpg-sign 4502f163416089731c099be6e22b37585c2e98a3
Merge made by the 'ort' strategy.
 pkgs/top-level/release-cuda.nix | 5 ++++-
 1 file changed, 4 insertions(+), 1 deletion(-)
$ nix-eval-jobs --workers 10 --max-memory-size 2048 --no-instantiate --meta --extra-experimental-features nix-command --option lint-url-literals fatal --nix-path 'nixpkgs=/home/reap/.cache/nixpkgs-review/rev-4502f163416089731c099be6e22b37585c2e98a3-1/nixpkgs nixpkgs-overlays=/tmp/tmp4lcmh1r_' --no-allow-import-from-derivation --expr 'import /nix/store/b7rfi1arp9w69jjh7kfljf5q35jzwn1n-nixpkgs-review-4.0.0/lib/python3.14/site-packages/nixpkgs_review/nix/listPackages.nix { systems = builtins.fromJSON '"'"''"'"'["x86_64-linux"]'"'"''"'"'; pkgs = null; }'
--------- Impacted packages on 'x86_64-linux' ---------
$ nix-eval-jobs --workers 10 --max-memory-size 2048 --extra-experimental-features nix-command --option lint-url-literals fatal --nix-path 'nixpkgs=/home/reap/.cache/nixpkgs-review/rev-4502f163416089731c099be6e22b37585c2e98a3-1/nixpkgs nixpkgs-overlays=/tmp/tmp4lcmh1r_' --no-allow-import-from-derivation --expr '(import /nix/store/b7rfi1arp9w69jjh7kfljf5q35jzwn1n-nixpkgs-review-4.0.0/lib/python3.14/site-packages/nixpkgs_review/nix/evalAttrs.nix { attr-json = /tmp/tmpl7gsrt6z; include-tests = false; })' --apply 'd: { inherit (d) exists broken; }'
--------- Report for 'x86_64-linux' ---------
Logs can be found under:
/home/reap/.cache/nixpkgs-review/rev-4502f163416089731c099be6e22b37585c2e98a3-1/logs

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review`
Commit: `4502f163416089731c099be6e22b37585c2e98a3`

---
### `x86_64-linux`


$ git worktree remove -f /home/reap/.cache/nixpkgs-review/rev-4502f163416089731c099be6e22b37585c2e98a3-1/nixpkgs
```
- Nixpkgs Release Notes
  - [ ] Package update: when the change is major or breaking.
- NixOS Release Notes
  - [ ] Module addition: when adding a new NixOS module.
  - [ ] Module update: when the change is significant.
- [x] Fits [CONTRIBUTING.md], [pkgs/README.md], [maintainers/README.md] and other READMEs.
- Formatted via official `nix fmt` (nixfmt + nixf-diagnose + keep-sorted + editorconfig-checker — 0 changes, 0 issues).

[NixOS tests]: https://nixos.org/manual/nixos/unstable/index.html#sec-nixos-tests
[Package tests]: https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md#package-tests
[nixpkgs-review usage]: https://github.com/Mic92/nixpkgs-review#usage

[CONTRIBUTING.md]: https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md
[lib/tests]: https://github.com/NixOS/nixpkgs/blob/master/lib/tests
[maintainers/README.md]: https://github.com/NixOS/nixpkgs/blob/master/maintainers/README.md
[nixos/tests]: https://github.com/NixOS/nixpkgs/blob/master/nixos/tests
[pkgs/README.md]: https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md
[pkgs/test]: https://github.com/NixOS/nixpkgs/blob/master/pkgs/test

---
GitHub: https://github.com/NixOS/nixpkgs/pull/515928
base-commit: a7fae8fcf6bea6522a134301af3dbc306b903797
