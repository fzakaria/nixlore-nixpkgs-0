From: "zzantares" <zzantares@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] vectorcode: build needs mcp v1 + working posthog on x86_64-linux
Date: Sat, 14 Nov 2026 13:54:04 +0000
Message-ID: <588181@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/588181
X-GitHub-Login: zzantares
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

posthog a dependency of vectorcode needed a test exclusion to make it build +
mcp 1.0 instead of mcp 2 wich nixpkgs ships now with.

After these changes the following works:

``` 
NIXPKGS_ALLOW_BROKEN=1 nix build --impure --no-link .#vectorcode
NIXPKGS_ALLOW_BROKEN=1 nix build --impure --no-link .#python3Packages.posthog
```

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

---
GitHub: https://github.com/NixOS/nixpkgs/pull/588181
base-commit: 01f56534aea0ebcf0d2fd30000d9e1827564211a
