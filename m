From: "imnotpoz" <imnotpoz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] rhythia: init at 0.2.0
Date: Sat, 12 Sep 2026 22:59:54 +0000
Message-ID: <562711@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/562711
X-GitHub-Login: imnotpoz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

this is an attempt to get [the new rhythia client](https://github.com/Rhythia/Client) working under nixpkgs (in contrast to https://github.com/NixOS/nixpkgs/pull/456538 which targets the [old client](github.com/Rhythia/sound-space-plus/))

currently drafting since this doesn't work yet, but I want to let people have a shot at getting this to work and discuss it here

this package aims to support both `x86_64-linux` and `aarch64-linux`~~, though currently `aarch64-linux` is blocked by [this issue](https://github.com/Rhythia/Client/issues/145) - it builds but fails instantly with~~

<s>outdated `aarch64-linux` logs</s>
<pre>`ERROR: No GDExtension library found for current OS and architecture (linux.arm64) in configuration file: res://addons/ffmpeg/ffmpeg.gdextension
   at: parse_gdextension_file (core/extension/gdextension_library_loader.cpp:364)
ERROR: GDExtension dynamic library not found: 'res://addons/ffmpeg/ffmpeg.gdextension'.
   at: open_library (core/extension/gdextension.cpp:740)
ERROR: Error loading extension: 'res://addons/ffmpeg/ffmpeg.gdextension'.
   at: load_extensions (core/extension/gdextension_manager.cpp:329)
Godot Engine v4.6.3.stable.mono.official.7d41c59c4 - https://godotengine.org
Vulkan 1.4.354 - Forward+ - Using Device #0: Unknown - Apple M2 Pro (G14S B1)

fish: Job 1, './result/bin/Rhythia' terminated by signal SIGSEGV (Address boundary error)`</pre>

please feel free to poke at the package and try running it ~~under `x86_64-linux` - on my machine it segfaults around a second after opening a fully black window with no godot errors - if you manage to push it forward a bit, resolve some issue or anything else I'd be grateful for either a comment under this issue, or a PR at https://github.com/imnotpoz/nixpkgs targetting this branch (`rhythia`)~~

rhythia now works! I haven't tested everything, so please feel free to try playing it from this package and comment about any issues

## Things done

- Built on platform:
  - [x] x86_64-linux
  - [x] aarch64-linux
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
- [ ] Fits [CONTRIBUTING.md], [pkgs/README.md], [maintainers/README.md] and other READMEs.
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
GitHub: https://github.com/NixOS/nixpkgs/pull/562711
base-commit: e63e1c7947e0c45cb88c126566f94b6cf0263863
