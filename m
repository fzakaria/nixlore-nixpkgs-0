From: "Caco4Cake" <Caco4Cake@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] firefox: add missing XSMP runtime libraries
Date: Sun, 29 Nov 2026 07:45:34 +0000
Message-ID: <594933@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/594933
X-GitHub-Login: Caco4Cake
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

When KDE session termination is triggered without the XSMP runtime libs, and you have more than one window open, KDE closes each window individually. This causes only the last of them to restore,
when the Firefox session restoration option is enabled.

Firefox loads libSM and libICE dynamically for XSMP support. Both libraries are present in the dependency closure, but they are missing from the wrapper's runtime library search path. This prevents Firefox from registering with the session manager.

Add libSM and libICE to the Linux runtime library list to enable XSMP support.

Manually adding the libraries to LD_LIBRARY_PATH resolved the session restoration issue. Confirmed on KDE Plasma (Wayland).

The patched Firefox 161.0 package builds successfully. The libraries are automatically loaded and session manager registration was confirmed with MozSM debug logging.

The patched package was tested with an isolated profile with two open windows,
both restored successfully after rebooting through the KDE GUI.

The nixfmt formatting check was performed and it passed.

I attempted `nix-build -A nixosTests.firefox --no-out-link`, but the execution was blocked because of missing
system features ({ uid-range}). Therefore I was unable to complete the automated runtime test.

AI was used to identify the cause of the issue and helped with the patch development,
all tests that could be completed were performed and verified by me.

Assisted-by: ChatGPT (GPT-6.2)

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
GitHub: https://github.com/NixOS/nixpkgs/pull/594933
base-commit: fb74b94a435a34a5affac49471b6c4703b096652
