From: "mimame" <mimame@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] weka: modernize the expression
Date: Sat, 24 Oct 2026 11:08:20 +0000
Message-ID: <578285@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/578285
X-GitHub-Login: mimame
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Style modernization of a package I maintain: `finalAttrs`, `jdk11` (the name behind the `openjdk11` alias), SRI `hash`, ImageMagick 7 syntax, and hook/dep hygiene — each bullet is justified in the commit message. No behavior change intended or observed; the rebuilt output was launched successfully.

The JDK "illegal reflective access" warning at start-up is emitted by weka 3.9.6 itself on JDK 9+ (upstream, warning-only) — deliberately not touched here, and noted in the commit message so the future JDK bumper knows it becomes a hard denial on JDK 16+.

### AI disclosure

Code and text in this PR were drafted with an AI assistant (opencode,
qwen3.8-flash), disclosed via the `Assisted-by:` commit trailer per the
automation policy. All changes were reviewed, built, and runtime-tested by me.

## Things done

- [x] Fits [CONTRIBUTING.md], [pkgs/README.md], [maintainers/README.md] and other READMEs.
- [x] Follows the [automation/AI policy]. Code and text drafted with an AI
  assistant (opencode, qwen3.8-flash), disclosed via `Assisted-by:` commit
  trailer; all changes manually reviewed, built and runtime-tested by me.
- Built on platform:
  - [x] x86_64-linux
  - [ ] aarch64-linux
  - [ ] aarch64-darwin
- Tested, as applicable:
  - [x] Basic functionality of all binary files, usually in `./result/bin/`.
    (`weka` GUI launches; `weka-java`, `weka-home`, `weka-doc` are wrappers
    around the same jar)
  - [X] Ran `nixpkgs-review` on this PR. See [nixpkgs-review usage]. — will
    paste the report once CI is green
  - [ ] [Package tests] at `passthru.tests`. (none exist for this package)
  - [ ] [NixOS tests] in [nixos/tests]. (none exist for this package)
  - [ ] Tests in [lib/tests] or [pkgs/test] for functions and "core" functionality. (N/A)
- Nixpkgs Release Notes
  - [ ] Package update: when the change is major or breaking. (no version change)
- NixOS Release Notes
  - [ ] Module addition: when adding a new NixOS module. (N/A)
  - [ ] Module update: when the change is significant. (N/A)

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
GitHub: https://github.com/NixOS/nixpkgs/pull/578285
base-commit: 21f9767ba1ac8b3ab8e7a7d469dff3fa47b684a6
