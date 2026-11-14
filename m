From: "ojw" <ojw@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] frigate: fix openvino model path
Date: Sat, 14 Nov 2026 22:23:57 +0000
Message-ID: <588380@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/588380
X-GitHub-Login: ojw
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This just changes a single-character typo in a model path -- ssdlite_mobilenet_v2 vs ssdlite_mobilnet_v2.

The typo was noticed by Claude Opus 5.5, but I made the one character change with my own human hands, and ran the nixpkgs-review.

nixpkgs-review output:
```
remote: Enumerating objects: 3320, done.
remote: Counting objects: 100% (2401/2401), done.
remote: Compressing objects: 100% (615/615), done.
remote: Total 3320 (delta 2112), reused 1846 (delta 1785), pack-reused 919 (from 2)
Receiving objects: 100% (3320/3320), 5.02 MiB | 9.09 MiB/s, done.
Resolving deltas: 100% (2157/2157), completed with 444 local objects.
From https://github.com/NixOS/nixpkgs
   092134fb1c12..01f56534aea0  master     -> refs/nixpkgs-review/0
$ git worktree prune
$ git worktree add /home/james/.cache/nixpkgs-review/rev-85153d007c0767c28e90f5738569f3c9431eb85b-1/nixpkgs 01f56534aea0ebcf0d2fd30000d9e1827564211a
Preparing worktree (detached HEAD 01f56534aea0)
Updating files: 100% (55712/55712), done.
HEAD is now at 01f56534aea0 iio-hyprland: 0-unstable-2026-02-26 -> 0-unstable-2026-09-07 (#564185)
Local evaluation for computing rebuilds
$ nix-eval-jobs --workers 13 --max-memory-size 2048 --no-instantiate --extra-experimental-features nix-command --option lint-url-literals fatal --nix-path 'nixpkgs=/home/james/.cache/nixpkgs-review/rev-85153d007c0767c28e90f5738569f3c9431eb85b-1/nixpkgs nixpkgs-overlays=/tmp/tmpgnag8zrx' --no-allow-import-from-derivation --expr 'import /nix/store/2b86rgkcj710iyxijskrniyb2jb30s2l-nixpkgs-review-4.0.0/lib/python3.14/site-packages/nixpkgs_review/nix/listPackages.nix { systems = builtins.fromJSON '"'"''"'"'["x86_64-linux"]'"'"''"'"'; pkgs = null; }'
$ git merge --no-ff --no-edit --no-gpg-sign 85153d007c0767c28e90f5738569f3c9431eb85b
Merge made by the 'ort' strategy.
 pkgs/by-name/fr/frigate/models/openvino/ssdlite_mobilenet_v2_coco/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)
$ nix-eval-jobs --workers 13 --max-memory-size 2048 --no-instantiate --meta --extra-experimental-features nix-command --option lint-url-literals fatal --nix-path 'nixpkgs=/home/james/.cache/nixpkgs-review/rev-85153d007c0767c28e90f5738569f3c9431eb85b-1/nixpkgs nixpkgs-overlays=/tmp/tmpgnag8zrx' --no-allow-import-from-derivation --expr 'import /nix/store/2b86rgkcj710iyxijskrniyb2jb30s2l-nixpkgs-review-4.0.0/lib/python3.14/site-packages/nixpkgs_review/nix/listPackages.nix { systems = builtins.fromJSON '"'"''"'"'["x86_64-linux"]'"'"''"'"'; pkgs = null; }'
--------- Impacted packages on 'x86_64-linux' ---------
1 package updated:
frigate

$ nix-eval-jobs --workers 13 --max-memory-size 2048 --extra-experimental-features nix-command --option lint-url-literals fatal --nix-path 'nixpkgs=/home/james/.cache/nixpkgs-review/rev-85153d007c0767c28e90f5738569f3c9431eb85b-1/nixpkgs nixpkgs-overlays=/tmp/tmpgnag8zrx' --no-allow-import-from-derivation --expr '(import /nix/store/2b86rgkcj710iyxijskrniyb2jb30s2l-nixpkgs-review-4.0.0/lib/python3.14/site-packages/nixpkgs_review/nix/evalAttrs.nix { attr-json = /tmp/tmpm0y8278g; include-tests = false; })' --apply 'd: { inherit (d) exists broken; }'
$ nix build --extra-experimental-features nix-command --option lint-url-literals fatal --nix-path 'nixpkgs=/home/james/.cache/nixpkgs-review/rev-85153d007c0767c28e90f5738569f3c9431eb85b-1/nixpkgs nixpkgs-overlays=/tmp/tmpgnag8zrx' --no-allow-import-from-derivation --no-link --keep-going --stdin --option build-use-sandbox relaxed
--------- Report for 'x86_64-linux' ---------
1 package built:
frigate

```
## Things done

- [x] Fits [CONTRIBUTING.md], [pkgs/README.md], [maintainers/README.md] and other READMEs.
- [x] Follows the [automation/AI policy].
- Built on platform:
  - [x] x86_64-linux
  - [ ] aarch64-linux
  - [ ] aarch64-darwin
- Tested, as applicable:
  - [x] Basic functionality of all binary files, usually in `./result/bin/`.
  - [x] Ran `nixpkgs-review` on this PR. See [nixpkgs-review usage].
  - [ ] [Package tests] at `passthru.tests`.
  - [ ] [NixOS tests] in [nixos/tests].
  - [ ] Tests in [lib/tests] or [pkgs/test] for functions and "core" functionality.
- [Nixpkgs Release Notes]
  - [ ] Package update: when the change is major or breaking.
- [NixOS Release Notes]
  - [ ] Module addition: when adding a new NixOS module.
  - [ ] Module update: when the change is significant.

[Package tests]: https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md#package-tests
[NixOS tests]: https://nixos.org/manual/nixos/unstable/index.html#sec-nixos-tests
[nixpkgs-review usage]: https://github.com/Mic92/nixpkgs-review#usage

[CONTRIBUTING.md]: https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md
[automation/AI policy]: https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#automationai-policy
[lib/tests]: https://github.com/NixOS/nixpkgs/blob/master/lib/tests
[maintainers/README.md]: https://github.com/NixOS/nixpkgs/blob/master/maintainers/README.md
[nixos/tests]: https://github.com/NixOS/nixpkgs/blob/master/nixos/tests
[pkgs/README.md]: https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md
[pkgs/test]: https://github.com/NixOS/nixpkgs/blob/master/pkgs/test
[Nixpkgs Release Notes]: https://github.com/NixOS/nixpkgs/blob/master/doc/release-notes
[NixOS Release Notes]: https://github.com/NixOS/nixpkgs/blob/master/nixos/doc/manual/release-notes

---
GitHub: https://github.com/NixOS/nixpkgs/pull/588380
base-commit: fc24711bb27c27b6d8beb7a921b5e4a1631a438f
