From: "srounce" <srounce@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] python3Packages.ifcopenshell: fix build with boost 1.91
Date: Sun, 13 Sep 2026 21:42:00 +0000
Message-ID: <563014@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/563014
X-GitHub-Login: srounce
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

boost 1.91 rewrote `boost::optional` and its converting constructor is now unconditionally explicit, so the aggregate brace-init of the `radius` member in the `profile_point` structs (`src/ifcgeom/profile_helper.h`) no longer compiles. This adds a patch switching those members to `std::optional<double>`, which keeps a non-explicit converting constructor, so all call sites compile unchanged. The project builds with C++17. No fix exists upstream yet.

Fixes #562782

## Things done

- Built on platform:
  - [x] x86_64-linux
  - [ ] aarch64-linux
  - [ ] aarch64-darwin
- Tested, as applicable:
  - [x] [Package tests](https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md#package-tests) at `passthru.tests` (full pytest suite ran in checkPhase: 1348 passed)
- [ ] Ran `nixpkgs-review` on this PR.
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md), [pkgs/README.md](https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md) and other READMEs.
- [x] Follows the [automation/AI policy](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#automationai-policy): patch and this PR summary authored with Claude Code (claude-fable-5), reviewed and build-tested by me.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/563014
base-commit: 7d846e56c5cef6ac25184f5820a55b446294d5a6
