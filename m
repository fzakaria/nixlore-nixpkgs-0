From: "agarmu" <agarmu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] zed-editor: fix build failure on aarch64-darwin
Date: Tue, 14 Jul 2026 06:30:01 +0000
Message-ID: <541713@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/541713
X-GitHub-Login: agarmu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The most recent hydra build of `zed-editor` [fails](https://hydra.nixos.org/build/337372687) with the following log:

  Tail of https://hydra.nixos.org/build/337372687/log <https://hydra.nixos.org/build/337372687/log>
<pre>`Running phase: fixupPhase
checking for references to /nix/var/nix/builds/nix-64129-3310804544/ in /nix/store/qx6vzq4anrvl98hbfcgk0k3qf2ivggfl-zed-editor-1.10.0-remote_server...
patching script interpreter paths in /nix/store/qx6vzq4anrvl98hbfcgk0k3qf2ivggfl-zed-editor-1.10.0-remote_server
stripping (with command strip and flags -S) in  /nix/store/qx6vzq4anrvl98hbfcgk0k3qf2ivggfl-zed-editor-1.10.0-remote_server/bin
checking for references to /nix/var/nix/builds/nix-64129-3310804544/ in /nix/store/pbdskvmi0ja2732jgagarvd0x6h604rf-zed-editor-1.10.0...
patching script interpreter paths in /nix/store/pbdskvmi0ja2732jgagarvd0x6h604rf-zed-editor-1.10.0
stripping (with command strip and flags -S) in  /nix/store/pbdskvmi0ja2732jgagarvd0x6h604rf-zed-editor-1.10.0/bin /nix/store/pbdskvmi0ja2732jgagarvd0x6h604rf-zed-editor-1.10.0/Applications
ERROR: noBrokenSymlinks: the symlink /nix/store/pbdskvmi0ja2732jgagarvd0x6h604rf-zed-editor-1.10.0/Applications/Zed.app/Contents/MacOS/git points to a missing target: /nix/store/01258rj9fvamcl4bf7yjffysmwyvd72i-git-2.54.0/bin/git
ERROR: noBrokenSymlinks: found 1 dangling symlinks, 0 reflexive symlinks and 0 unreadable symlinks
`</pre>

The reason for the broken symlink is that `git` is actually _not depended on_ by `zed-editor` on `aarch64-darwin`; this can be fixed by simply adding it to the `buildInputs` for the derivation, conditioned on the `hostPlatform` being a Darwin platform.

NB. If you suggest any changes, I would appreciate if you could also build/test yourself... my laptop took ~1hr to build/test the derivation the first time, so I am unlikely to be able to build it again myself.

## Things done

- Built on platform:
  - [ ] x86_64-linux
  - [ ] aarch64-linux
  - [X] aarch64-darwin
- Tested, as applicable:
  - [ ] [NixOS tests] in [nixos/tests].
  - [X] [Package tests] at `passthru.tests`.
  - [ ] Tests in [lib/tests] or [pkgs/test] for functions and "core" functionality.
- [X] Ran `nixpkgs-review` on this PR. See [nixpkgs-review usage].
- [X] Tested basic functionality of all binary files, usually in `./result/bin/`.
- Nixpkgs Release Notes
  - [ ] Package update: when the change is major or breaking.
- NixOS Release Notes
  - [ ] Module addition: when adding a new NixOS module.
  - [ ] Module update: when the change is significant.
- [X] Fits [CONTRIBUTING.md], [pkgs/README.md], [maintainers/README.md] and other READMEs.
- [X] Follows the [automation/AI policy].

[NixOS tests]: https://nixos.org/manual/nixos/unstable/index.html#sec-nixos-tests
[Package tests]: https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md#package-tests
[nixpkgs-review usage]: https://github.com/Mic92/nixpkgs-review#usage

[CONTRIBUTING.md]: https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md
[automation/AI policy]: https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#automationai-policy
[lib/tests]: https://github.com/NixOS/nixpkgs/blob/master/lib/tests
[maintainers/README.md]: https://github.com/NixOS/nixpkgs/blob/master/maintainers/README.md
[nixos/tests]: https://github.com/NixOS/nixpkgs/blob/master/nixos/tests
[pkgs/README.md]: https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md
[pkgs/test]: https://github.com/NixOS/nixpkgs/blob/master/pkgs/test

---
GitHub: https://github.com/NixOS/nixpkgs/pull/541713
base-commit: 0ab1e092aa212deb38a0deb8749dfb77acdd5218
