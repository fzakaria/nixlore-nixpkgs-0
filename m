From: "jakob1379" <jakob1379@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] t3code: fix native addons failing to load under electron
Date: Mon, 05 Oct 2026 01:32:01 +0000
Message-ID: <570343@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/570343
X-GitHub-Login: jakob1379
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

On x86_64-linux, `t3code-desktop` 0.0.44 is unusable, I am unsure why this didn't show up in my latest PR, as it was working for me, then. The desktops app's backend exits with code 1 on startup and restarts in a loop. `~/.t3/userdata/logs/server-child.log` shows `NodePtyModuleLoadError: Failed to load node-pty for linux-x64`.

Root cause identified to be node-pty, which moved from 1.1.0 to 1.2.0-beta.15. 1.1.0 and had no Linux prebuilds, so `pnpm rebuild` compiled it with the Nix toolchain, and the linker wrapper set a RUNPATH for libstdc++. 1.2.0 ships prebuilt binaries, which `dontPatchELF = true` leaves without that RUNPATH. Plain `nodejs` loads libstdc++ itself, so `t3` still worked. Nixpkgs' Electron doesn't load it, so `pty.node` fails to dlopen when the server runs under `ELECTRON_RUN_AS_NODE`.

This PR adds the libstdc++ rpath to host-platform `*.node` addons in `postFixup`. `dontPatchELF` stays as it is for the vendored foreign-platform binaries. I didn't use `LD_LIBRARY_PATH` in the wrapper because it would leak into every shell spawned through node-pty.

Verified: before the fix, `ELECTRON_RUN_AS_NODE=1 electron -e "require('.../prebuilds/linux-x64/pty.node')"` fails with `libstdc++.so.6: cannot open shared object file`. After changing it, the same command loads.

cc @iamanaws @qweered

AI disclosure: I developed this change with Claude Code (claude-opus-5-5). The commit carries an `Assisted-by:` trailer.

## Things done

- Built on platform:
  - [x] x86_64-linux
  - [ ] aarch64-linux
  - [ ] aarch64-darwin
- Tested, as applicable:
  - [ ] [NixOS tests] in [nixos/tests].
  - [ ] [Package tests] at `passthru.tests`.
  - [ ] Tests in [lib/tests] or [pkgs/test] for functions and "core" functionality.
- [ ] Ran `nixpkgs-review` on this PR. See [nixpkgs-review usage].
- [ ] Tested basic functionality of all binary files, usually in `./result/bin/`.
- Nixpkgs Release Notes
  - [ ] Package update: when the change is major or breaking.
- NixOS Release Notes
  - [ ] Module addition: when adding a new NixOS module.
  - [ ] Module update: when the change is significant.
- [x] Fits [CONTRIBUTING.md], [pkgs/README.md], [maintainers/README.md] and other READMEs.
- [ ] Follows the [automation/AI policy].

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
GitHub: https://github.com/NixOS/nixpkgs/pull/570343
base-commit: f234165e48dc374d059aad7b9687430b094cf140
