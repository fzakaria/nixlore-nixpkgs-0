From: "khaneliman" <khaneliman@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] modsecurity_standalone: 2.9.12 -> 2.9.15, use Lua 5.5
Date: Wed, 07 Oct 2026 15:18:00 +0000
Message-ID: <571363@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/571363
X-GitHub-Login: khaneliman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Update ModSecurity v2 and move its optional Lua support from the 5.2 compatibility input to Lua 5.5, which 2.9.13 supports ([#3527](https://github.com/owasp-modsecurity/ModSecurity/pull/3527)).

2.9.15 fixes GHSA-cxqf-vgrr-xxrv, GHSA-2vqc-36qp-ccmw, GHSA-jx3r-phvx-2jmj, GHSA-qrch-pjfr-9g47, GHSA-4j47-8qcr-jf59 and GHSA-5pww-8rfg-9crf, so the version bump commit is worth backporting on its own. Other changes worth knowing about:
- 2.9.13 removed the NGINX connector, so the `nginx` output (a copy of the source tree for building it) is dropped. Nothing in Nixpkgs uses it; `nginxModules.modsecurity` uses libmodsecurity 3.x.
- 2.9.14 removed the deprecated `REQBODY_PROCESSOR_ERROR` and `REQBODY_PROCESSOR_ERROR_MSG` variables.
- libinjection is now a submodule.

Lua stays off by default, so the default package doesn't change from the Lua switch.

Changelogs: [2.9.13](https://github.com/owasp-modsecurity/ModSecurity/releases/tag/v2.9.13), [2.9.14](https://github.com/owasp-modsecurity/ModSecurity/releases/tag/v2.9.14), [2.9.15](https://github.com/owasp-modsecurity/ModSecurity/releases/tag/v2.9.15).

Related to #570322.

Built on x86_64-linux with Lua off and on, at both commits; the upstream check and `mlogc` version check passed. With `luaSupport = true`, Apache httpd 2.4.69 loaded `mod_security2.so` with a `SecRuleScript` rule using `m.getvar`: a matching request got 403 and logged "ModSecurity rule executed with Lua 5.5", a non-matching one got 200.

## Things done

- Built on platform:
  - [x] x86_64-linux
  - [x] aarch64-linux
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
- [x] Follows the [automation/AI policy].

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

PR description assisted by Claude Code (Claude Opus 5.5).

---
GitHub: https://github.com/NixOS/nixpkgs/pull/571363
base-commit: 00c50f8dc7701b234729cd0f6dea57bcd2c6d5d8
