From: "TyceHerrman" <TyceHerrman@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/6] stats: refactor build to data-driven Nix functions
Date: Wed, 15 Jul 2026 21:24:02 +0000
Message-ID: <542371@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/542371
X-GitHub-Login: TyceHerrman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Refactors the existing Stats 3.0.13 build around a shared, data-driven module configuration. The package attribute, app bundle, and `$out/bin/stats` interface are unchanged.

The rewrite addresses the maintainer review by:

- building every module, including Sensors' Objective-C source, through one shared builder;
- scoping IOReport linkage to CPU, GPU, and Sensors;
- preserving upstream's `Info.plist`, merging actool metadata, and removing the unused privileged-helper declaration;
- requiring all module `config.plist` files at build time; and
- using `makeBinaryWrapper` so Bash is not retained in the runtime closure.

Additional verification:

- Ran targeted `treefmt`, `git diff --check`, and `nix-build -A stats --no-out-link` before each of the six commits.
- `nixpkgs-review rev HEAD -p stats --systems aarch64-darwin --no-shell`: 1 package built (`stats`).
- Verified `CFBundleShortVersionString = 3.0.13`, upstream `CFBundleVersion = 835`, `NSAppleEventsUsageDescription` is present, and `SMPrivilegedExecutables` is absent.
- Verified all 11 frameworks and all 10 module configs are installed.
- Verified only CPU, GPU, and Sensors link IOReport.
- Verified `$out/bin/stats` is a Mach-O binary wrapper, the runtime closure contains no Bash, and closure size falls from 14.0 MiB to 11.2 MiB.
- Verified `codesign --verify --deep --strict`.
- Interactive launch testing could not be confirmed from the Codex sandbox: the rewritten build, the untouched master build, and the installed Home Manager app all fail through this session's LaunchServices boundary in the same way. `x86_64-darwin` was not tested locally.

Automation disclosure: This contribution, including the code changes and pull request summary, was prepared with assistance from Codex (GPT-5).

## Things done

- Built on platform:
  - [ ] x86_64-linux
  - [ ] aarch64-linux
  - [x] aarch64-darwin
- Tested, as applicable:
  - [ ] [NixOS tests] in [nixos/tests].
  - [ ] [Package tests] at `passthru.tests`.
  - [ ] Tests in [lib/tests] or [pkgs/test] for functions and "core" functionality.
- [x] Ran `nixpkgs-review` on this PR. See [nixpkgs-review usage].
- [ ] Tested basic functionality of all binary files, usually in `./result/bin/`.
- Nixpkgs Release Notes
  - [ ] Package update: when the change is major or breaking.
- NixOS Release Notes
  - [ ] Module addition: when adding a new NixOS module.
  - [ ] Module update: when the change is significant.
- [x] Fits [CONTRIBUTING.md], [pkgs/README.md], [maintainers/README.md] and other READMEs.
- [x] Follows [automation/AI policy].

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
GitHub: https://github.com/NixOS/nixpkgs/pull/542371
base-commit: aab1f6e3b9fa2ab400580b251ef82cc7118a403d
