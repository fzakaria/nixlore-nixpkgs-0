From: "yangkx1024" <yangkx1024@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] mulu: init at 1.2.4
Date: Mon, 12 Oct 2026 03:08:22 +0000
Message-ID: <573052@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/573052
X-GitHub-Login: yangkx1024
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Mulu is a lightweight MTP client for browsing, importing and exporting files on Android phones and cameras, built with GPUI and mtp-rs.

Homepage: https://github.com/yangkx1024/mulu

I'm the upstream author and will maintain the package.

Notes:
- The `updater` cargo feature (in-app GitHub release check) is disabled. Updates come through nixpkgs.
- `doCheck = false` because upstream has no test suite. The check phase only rebuilt the crate graph.
- GPUI dlopens Vulkan, EGL and wayland-client at runtime, so they are added to the rpath in `postFixup`. This follows `zed-editor`.
- Accessing a phone requires udev rules granting the user access to MTP devices, e.g. `services.udev.packages = [ pkgs.libmtp ];`.

## Things done

- Built on platform:
  - [x] x86_64-linux
  - [ ] aarch64-linux
  - [ ] aarch64-darwin
- Tested, as applicable:
  - [ ] [NixOS tests] in [nixos/tests].
  - [ ] [Package tests] at `passthru.tests`.
  - [ ] Tests in [lib/tests] or [pkgs/test] for functions and "core" functionality.
- [x] Ran `nixpkgs-review` on this PR. See [nixpkgs-review usage].
- [x] Tested basic functionality of all binary files, usually in `./result/bin/`.
- Nixpkgs Release Notes
  - [ ] Package update: when the change is major or breaking.
- NixOS Release Notes
  - [ ] Module addition: when adding a new NixOS module.
  - [ ] Module update: when the change is significant.
- [x] Fits [CONTRIBUTING.md], [pkgs/README.md], [maintainers/README.md] and other READMEs.
- [x] Follows the [automation/AI policy].

Drafted with Claude Code (Claude Opus 5.5); reviewed, built and tested by me on NixOS (x86_64-linux, Wayland and X11).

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
GitHub: https://github.com/NixOS/nixpkgs/pull/573052
base-commit: bd32d225171657e764c052a7c09f91679c4d0195
