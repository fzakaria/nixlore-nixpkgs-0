From: "brainrake" <brainrake@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] nixos/camilladsp: init module
Date: Thu, 03 Dec 2026 10:37:33 +0000
Message-ID: <597019@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/597019
X-GitHub-Login: brainrake
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Add a `services.camilladsp` module for the [CamillaDSP](https://github.com/HEnquist/camilladsp) audio processing daemon.

Configuration is a first-class choice between three modes:

- `settings`: immutable YAML rendered into the Nix store.
- `configFile`: immutable YAML file, read as-is.
- `mutableConfig`: runtime-managed configuration at a writable `path` (default `/var/lib/camilladsp/config.yml`), optionally seeded once from `initial`. CamillaGUI and similar tools can save changes there.

The modes are mutually exclusive and validated by assertions. A module chapter documents each mode (`meta.doc`). `wait = true` starts CamillaDSP with `--wait` and no config file, for websocket-only startup. The module also waits for device paths listed in `waitForSystemdPaths`, exposes the websocket `address`/`port` with `openFirewall`, and runs as a dedicated system user in the `audio` group.

A separate PR for a CamillaGUI module will follow; this one is only the daemon.

Note: the nixpkgs package builds `audio_thread_priority` with `default-features = false`, so CamillaDSP's realtime promotion is currently a no-op. The module therefore does not expose `LimitRTPRIO` or a realtime priority option.

## Things done

- [x] Fits [CONTRIBUTING.md], [pkgs/README.md], [maintainers/README.md] and other READMEs.
- [x] Follows the [automation/AI policy].
- Built on platform:
  - [x] x86_64-linux
  - [ ] aarch64-linux
  - [ ] aarch64-darwin
- Tested, as applicable:
  - [ ] Basic functionality of all binary files, usually in `./result/bin/`.
  - [ ] Ran `nixpkgs-review` on this PR. See [nixpkgs-review usage].
  - [ ] [Package tests] at `passthru.tests`.
  - [x] [NixOS tests] in [nixos/tests].
  - [ ] Tests in [lib/tests] or [pkgs/test] for functions and "core" functionality.
- [Nixpkgs Release Notes]
  - [ ] Package update: when the change is major or breaking.
- [NixOS Release Notes]
  - [x] Module addition: when adding a new NixOS module.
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

Assisted-by: omp (openrouter/deepseek/deepseek-v4.1-flash-1017)

---
GitHub: https://github.com/NixOS/nixpkgs/pull/597019
base-commit: 2577efdff3953c2bfb74416b80cb41ae04121a37
