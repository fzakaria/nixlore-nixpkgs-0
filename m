From: "emilylange" <emilylange@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] music-assistant: fix running the built-in snapcast server
Date: Tue, 14 Oct 2025 21:52:29 +0000
Message-ID: <452078@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/452078
X-GitHub-Login: emilylange
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This patch fixes two issues that would otherwise prevent the built-in `snapserver` to run. Running `music-assistant` with an external `snapserver` is not affected by those.

1. `snapserver` prior to `v0.30.0` allowed arbitrary code execution in the `AddStream` (and `RemoveStream`) JSON RPC API method that `music-assistant` uses to load a custom control script (plugin). To fix this rather severe vulnerability, `snapserver` `v0.30.0` removed those affected methods altogether, only for them to return with new security measures in `v0.31.0`. Most relevant for us and this patch, the control script must be located in the `[stream].plugin_dir` now, which is unset by default. So to be able to load the control script `music-assistant` uses for the built-in `snapserver`, we simply pass `--stream.plugin_dir` with the correct directory as parameter when starting `snapserver`

2. `snapserver` exits with an error message on start up when it cannot read the configuration file since `v0.32.0`. To fix this, we tell `snapserver` to read `/dev/null` as config instead of the default (non-existent) `/etc/snapserver.conf`

## Things done

- Built on platform:
  - [x] x86_64-linux
  - [ ] aarch64-linux
  - [ ] x86_64-darwin
  - [ ] aarch64-darwin
- Tested, as applicable:
  - [ ] [NixOS tests] in [nixos/tests].
  - [ ] [Package tests] at `passthru.tests`.
  - [ ] Tests in [lib/tests] or [pkgs/test] for functions and "core" functionality.
- [ ] Ran `nixpkgs-review` on this PR. See [nixpkgs-review usage].
- [x] Tested basic functionality of all binary files, usually in `./result/bin/`.
- Nixpkgs Release Notes
  - [ ] Package update: when the change is major or breaking.
- NixOS Release Notes
  - [ ] Module addition: when adding a new NixOS module.
  - [ ] Module update: when the change is significant.
- [x] Fits [CONTRIBUTING.md], [pkgs/README.md], [maintainers/README.md] and other READMEs.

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
GitHub: https://github.com/NixOS/nixpkgs/pull/452078
base-commit: 96414a48f9ee39f86470192ebc10165d3eeeaefd
