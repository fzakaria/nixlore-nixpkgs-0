From: "r-burns" <r-burns@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/3] [backport staging-26.05] llvmPackages_22.libclc: fix eval + build
Date: Wed, 08 Jul 2026 00:03:14 +0000
Message-ID: <539419@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/539419
X-GitHub-Login: r-burns
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Manual backport of https://github.com/NixOS/nixpkgs/pull/535109 (cherry-pick of https://github.com/NixOS/nixpkgs/commit/3605cd7b4275c84e56f9ce67c20dcc969f9d226d failed to apply cleanly as the glslang test fix does not exist on staging-26.05).

To save you a click, previous PR rationale:

> I noticed the new llvmPackages_22 set has a broken libclc, mostly due to greater requirements for its underlying SPIRV dependencies. This fixes those, as well as a small tweak to keep libclc building after prepare_builtins was removed.

and backporting rationale:

> It looks like 26.05 is affected by the same issue, and this seems eligible for a backport IMO as it's only adding new versions, fixes for versions that were broken, and a nonbreaking patch to SPIRV headers to support the newly required features. It also appears to have been proven nonbreaking from what I've seen in the current staging-next iteration, so I'll propose it for a backport.

## Things done

- Built on platform:
  - [x] x86_64-linux
  - [ ] aarch64-linux
  - [ ] aarch64-darwin
- Tested, as applicable:
  - [ ] [NixOS tests] in [nixos/tests].
  - [ ] [Package tests] at `passthru.tests`.
  - [ ] Tests in [lib/tests] or [pkgs/test] for functions and "core" functionality.
- [ ] Ran `nixpkgs-review` on this PR. See [nixpkgs-review usage].
- [ ] Tested basic functionality of all binary files, usually in `./result/bin/`.
- Nixpkgs Release Notes
  - [ ] Package update: when the change is major or breaking.
- NixOS Release Notes
  - [ ] Module addition: when adding a new NixOS module.
  - [ ] Module update: when the change is significant.
- [ ] Fits [CONTRIBUTING.md], [pkgs/README.md], [maintainers/README.md] and other READMEs.
- [ ] Follows the [automation/AI policy].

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
GitHub: https://github.com/NixOS/nixpkgs/pull/539419
base-commit: 25b9cc5b43a95b9a59e3b4ccc0dbc34aefef7fd3
