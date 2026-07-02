From: "MattSturgeon" <MattSturgeon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] nixpkgs-vet: add Nixpkgs CI team as maintainers
Date: Thu, 02 Jul 2026 13:42:58 +0000
Message-ID: <537805@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/537805
X-GitHub-Login: MattSturgeon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I noticed I wasn't getting pinged on nixpkgs-vet PRs. @NixOS/nixpkgs-ci are nominally the upstream maintainers, so it makes sense the team would also be package maintainers.

I kept explicit non-team maintainers as-is, even though some of them are also CI team members:
```shell
$ nix-instantiate --eval --strict --json -A nixpkgs-vet.meta.nonTeamMaintainers | jq --raw-output '.[] | .github'
mdaniels5757
philiptaron
willbush
```
```shell
$ nix-instantiate --eval --strict --json -A nixpkgs-vet.meta.maintainers | jq --raw-output '.[] | .github'
mdaniels5757
philiptaron
willbush
MattSturgeon
Mic92
zowoq
```
## Things done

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
GitHub: https://github.com/NixOS/nixpkgs/pull/537805
base-commit: 2f240ca64afc299157bcbe0e7f7f8ff9f3d7e6ab
