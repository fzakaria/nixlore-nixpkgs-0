From: "u3kkasha" <u3kkasha@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] antigravity-cli: fix updateScript and refactor versioning
Date: Wed, 01 Jul 2026 03:13:43 +0000
Message-ID: <537276@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/537276
X-GitHub-Login: u3kkasha
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Problem
The automated update bot (`r-ryntm` / `nixpkgs-update`) was failing to update `antigravity-cli` because it checks if the old version string followed by a double quote exists in the package's Nix file (e.g. searching for `"1.0.12\""`). However, in `antigravity-cli`'s `package.nix`, the version attribute was defined dynamically:
```nix
wholeVersion = "1.0.12-6156052174077952";
version = builtins.head (lib.splitString "-" wholeVersion);
```
Since `1.0.12` is followed by a hyphen (`-`) rather than a double quote (`"`), the bot's check failed. Furthermore, the custom `update.sh` script required a full Nix evaluation of Nixpkgs, which fails inside sparse checkouts.

### Solution
1. **Refactored Variable Structure**: Declared `version` and `buildId` as separate variables in `package.nix`, defining `wholeVersion` dynamically via interpolation:
   ```nix
   version = "1.0.12";
   buildId = "6156052174077952";
   wholeVersion = "${version}-${buildId}";
   ```
   This exposes the version string as a simple literal `"1.0.12"` so that the bot can find and replace it.
2. **Rewrote `update.sh`**: Modified the script to parse the version locally using grep, construct the URLs, and update the fields using a Python string-replacement snippet instead of calling `update-source-version` and `nix-instantiate` on the root of Nixpkgs. This makes it completely self-contained and compatible with sparse checkouts.

---

## Things done

- Built on platform:
  - [X] x86_64-linux
  - [ ] aarch64-linux
  - [ ] aarch64-darwin
- Tested, as applicable:
  - [ ] [NixOS tests] in [nixos/tests].
  - [ ] [Package tests] at `passthru.tests`.
  - [ ] Tests in [lib/tests] or [pkgs/test] for functions and "core" functionality.
  - [X] Verified syntax of `package.nix` with `nix-instantiate --parse`
  - [X] Verified that `update.sh` runs successfully locally and updates files
- [ ] Ran `nixpkgs-review` on this PR. See [nixpkgs-review usage].
- [X] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md)
- [X] Follows the [automation/AI policy](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#automationai-policy)

*Disclosure: This contribution was prepared with the assistance of Gemini 3.5 Flash (Medium) via Antigravity CLI.*

---
GitHub: https://github.com/NixOS/nixpkgs/pull/537276
base-commit: 536c906eb9a9a2a38e7a454f4a4ff254b1e6f493
