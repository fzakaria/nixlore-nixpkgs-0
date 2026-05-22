From: "tembleking" <tembleking@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] schemathesis: init at 4.19.0
Date: Fri, 22 May 2026 09:14:02 +0000
Message-ID: <522967@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/522967
X-GitHub-Login: tembleking
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Adds `schemathesis` 4.19.0 — adaptive API testing for OpenAPI and GraphQL. Packaged both as a Python library (`python3Packages.schemathesis`) and as a CLI application (`schemathesis`, alias `st`) using `toPythonApplication`, per the nixpkgs Python guide for packages used as both library and app.

**Blocked on these prerequisite PRs:**

- [ ] #522950 `python3Packages.harfile: init at 0.4.0`
- [ ] #522951 `python3Packages.hypothesis-jsonschema: init at 0.23.1`
- [ ] #522953 `python3Packages.starlette-testclient: init at 0.4.1`
- [ ] #522955 `python3Packages.hypothesis-graphql: init at 0.12.0`
- [ ] #522966 `python3Packages.jsonschema-rs: 0.39.0 -> 0.46.5`

Marked draft until those merge. Build verified locally with the five branches applied; both `schemathesis --version` and `st --version` report `4.19.0`.

Tests disabled (`doCheck = false`): the suite (~288 files) requires `hypothesis-openapi` which isn't in nixpkgs, plus heavy network/property-based fixtures. `pythonImportsCheck` and the CLI smoke test cover the basics; tests can be enabled in a follow-up.

###### Things done

- Built on platform(s)
  - [ ] x86_64-linux
  - [ ] aarch64-linux
  - [ ] x86_64-darwin
  - [x] aarch64-darwin
- [x] Tested via `nix-build`
- [x] CLI smoke test (`schemathesis --version`, `st --version`) passes
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md)

---
GitHub: https://github.com/NixOS/nixpkgs/pull/522967
base-commit: 23fb1160da1d577af3785790e0a2f5c2839e23e1
