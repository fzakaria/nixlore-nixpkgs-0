From: "diogotcorreia" <diogotcorreia@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] [26.05] dawarich: fix for GHSA-x483-3xv3-vp52
Date: Mon, 28 Sep 2026 13:52:13 +0000
Message-ID: <567878@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/567878
X-GitHub-Login: diogotcorreia
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Fixes unauthenticated registration bypass when registration is disabled.
https://github.com/Freika/dawarich/security/advisories/GHSA-x483-3xv3-vp52

See also:
- #562932

I have tested this extensively, checking that:
- it was possible to register an account when `ALLOW_EMAIL_PASSWORD_REGISTRATION=false` before the patch
- such was not possible after the patch
- if `ALLOW_EMAIL_PASSWORD_REGISTRATION=true`, it is still possible to register
- when `ALLOW_EMAIL_PASSWORD_REGISTRATION=false` and OIDC is configured, a different error message is shown, just like upstream

I used the following command to test:
```
curl localhost/api/v1/auth/register  --json '{"email": "example@example.com", "password": "123456123456", "password_confirmation": "123456123456"}'
```
I have simplified upstream's patch (https://github.com/Freika/dawarich/commit/46be6bab0393522183f9f18b48d9639ebc2820f4) since 1.7.5 does not have i18n for messages nor invitation support for the `api/v1/auth/register` endpoint. I have also skipped patching the tests, as we don't currently run those.

## Things done

- Built on platform:
  - [x] x86_64-linux
  - [ ] aarch64-linux
  - [ ] aarch64-darwin
- Tested, as applicable:
  - [x] [NixOS tests] in [nixos/tests].
  - [x] [Package tests] at `passthru.tests`.
  - [ ] Tests in [lib/tests] or [pkgs/test] for functions and "core" functionality.
- [ ] Ran `nixpkgs-review` on this PR. See [nixpkgs-review usage].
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

---
GitHub: https://github.com/NixOS/nixpkgs/pull/567878
base-commit: 74e5b575d8eb97a75c945ef02eb709ddc51fff87
