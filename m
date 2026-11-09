From: "l0r3v" <l0r3v@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] inetutils: 2.7 -> 2.8
Date: Mon, 09 Nov 2026 18:32:58 +0000
Message-ID: <585619@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/585619
X-GitHub-Login: l0r3v
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

changelog: https://lists.gnu.org/archive/html/info-gnu/2026-04/msg00012.html
## Things done

Updated package inetutils to 2.8. The release contains the fixes for
  CVE-2026-24061, CVE-2026-28372 and CVE-2026-32746, so the corresponding patches are dropped. Also dropped the Dropped the two paches for libls tests since upstream improved them, so workarounds are not needed.

Initially tried disabling GCC warnings to work around a build failure but
with the assistance of an llm, identified NIX_CFLAGS_COMPILE = "-Wformat". This resolves the -Wformat-security / -Wformat compiler flag issue while keeping the warnings enabled.

I am unfortunately unable to test the build on darwin myself, if someone can do it, it would be much appreciated.

The impacted package count is large (~1.4k), but it is almost entirely
`home-assistant` and `homeassistant-test-*`: `home-assistant` embeds
`${inetutils}/bin` in its test `PATH`. A few Python packages have
`inetutils` only in `nativeCheckInputs`. I targeted `staging` per the
mass-rebuild policy; let me know if you prefer otherwise.

AI disclosure: I used OpenCode (DeepSeek V4.1 Flash) to debug the
`-Wformat` flag issue and to review this description. All changes were
reviewed and tested by me.

- [x] Fits [CONTRIBUTING.md], [pkgs/README.md], [maintainers/README.md] and other READMEs.
- [x] Follows the [automation/AI policy].
- Built on platform:
  - [x] x86_64-linux
  - [ ] aarch64-linux
  - [ ] aarch64-darwin
- Tested, as applicable:
  - [x] Basic functionality of all binary files, usually in `./result/bin/`.
  - [ ] Ran `nixpkgs-review` on this PR. See [nixpkgs-review usage].
  - [ ] [Package tests] at `passthru.tests`.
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
GitHub: https://github.com/NixOS/nixpkgs/pull/585619
base-commit: 46270bb1180b03993c9bde27dd0dbacf6c52f4e9
