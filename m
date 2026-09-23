From: "KiaraGrouwstra" <KiaraGrouwstra@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] nixos/pixelfed: quote string values in `.env`
Date: Wed, 23 Sep 2026 10:51:45 +0000
Message-ID: <566144@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/566144
X-GitHub-Login: KiaraGrouwstra
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Things done

Pixelfed reads its `.env` file with `vlucas/phpdotenv`. The module writes `services.pixelfed.settings` to this file without quotes. An unquoted value has these problems in `phpdotenv`:

- A value with a space causes the error "unexpected whitespace". Examples are `APP_NAME = "My Pixelfed"` and `TRUST_PROXIES = "127.0.0.1/8, ::1/128"`.
- A `#` starts a comment, and the parser removes the remaining part of the value.
- A `$` starts a variable interpolation.

This change writes each string value in double quotes. It escapes the characters that are special in a double-quoted value: `\`, `"`, `$`, newline and carriage return. Integers and booleans do not change.

Tests:

- `nixosTests.pixelfed.standard` passes. The test now sets `APP_NAME = "Pixelfed test #1"` and makes sure that the page shows the full name.
- I parsed a generated `.env` with the `phpdotenv` of the pixelfed package (`Dotenv::createArrayBacked`). Values with a space, `#`, `"`, `\`, `$HOME`, `${APP_URL}` and a newline all parsed to the literal input.

Users who quote values in `settings` themselves as a workaround must remove these quotes, because the module now adds them.

## Things done

- Built on platform:
  - [x] x86_64-linux
  - [ ] aarch64-linux
  - [ ] aarch64-darwin
- Tested, as applicable:
  - [x] [NixOS tests] in [nixos/tests].
  - [ ] [Package tests] at `passthru.tests`.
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

Assisted-by: Claude:claude-opus-5-5

https://claude.ai/code/session_01J5zauTjMyBUyp4Wnr3ewKc

---
GitHub: https://github.com/NixOS/nixpkgs/pull/566144
base-commit: cd8722a35e85a4aae61ef17e21003a0dd85247d1
