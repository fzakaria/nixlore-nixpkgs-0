From: "keenanweaver" <keenanweaver@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/7] gpu-screen-recorder{,-gtk,-notification,-ui}: modernize
Date: Thu, 29 Oct 2026 00:51:13 +0000
Message-ID: <580322@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/580322
X-GitHub-Login: keenanweaver
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thought it would be alright to open this up in one MR as I maintain all of these.

- Modernize packages & module to current nixpkgs standards
- Fix issues with the modules: actually install the overridden packages, add the systemd unit (disabled by default), add GTK option
- Also made ui/gtk automatically enable gsr in the module
- Use patchelf in a postFixup instead of `LD_LIBRARY_PATH` in the postInstall makeWrapper
- Explicitly set meson build type, add `app_audio` flag
- ~Use update script combinator to update all components at once (excluding GTK as it is considered deprecated)~
- Format with `pedantix`
- Init tests

Only tested on AMD. Would love anyone with NVIDIA or Intel cards to verify everything works for them.

I see a system tray icon now when the UI is running, which I think was fixed by using the overriden package. Another note is if you enable both GTK and UI in the module, you have to toggle the old/new UI in the config file so you can go back and forth. It's intended to pick one or the other. Didn't want to make them mutually exclusive in the code, though.

@dec05eba Do you have any thoughts on these changes, specifically the update script one? This will let the nixpkgs bot update all the components in one go only when gsr itself it updated. If you update UI/notification a bunch, but not gsr, we won't get those updates until gsr is tagged with a new version. Is that ideal or should we continue updating them asynchronously?

## LLM Disclosure
- I used Claude Code to help me choose good tests and draft the code for them. I've tested thoroughly and think it's good to commit, but obviously will take any suggestions to make the code better. I also used it for the nvenc/ffmpeg issue detailed in this thread.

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
  - [x] [Package tests] at `passthru.tests`.
  - [ ] [NixOS tests] in [nixos/tests].
  - [ ] Tests in [lib/tests] or [pkgs/test] for functions and "core" functionality.
- Nixpkgs Release Notes
  - [ ] Package update: when the change is major or breaking.
- NixOS Release Notes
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

---
GitHub: https://github.com/NixOS/nixpkgs/pull/580322
base-commit: 577e5b3393ab727c2cd3768ef981a7ba7d8c120d
