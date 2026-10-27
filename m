From: "debtquity" <debtquity@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] python3Packages.hoomd-blue: 6.0.0 -> 7.2.1; python3Packages.hoomd-blue: add debtquity as maintainer; python3Packages.gsd: 4.2.0 -> 5.0.1; python3Packages.gsd: add debtquity as maintainer
Date: Tue, 27 Oct 2026 18:54:58 +0000
Message-ID: <579046.rc4392863537@nixpkgs.nixlore.dev>
In-Reply-To: <579046.rc4389685374@nixpkgs.nixlore.dev>
References: <579046@nixpkgs.nixlore.dev> <579046.rc4389685374@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/579046#discussion_r4392863537
X-GitHub-Login: debtquity
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/hoomd-blue/default.nix b/pkgs/development/python-modules/hoomd-blue/default.nix
> @@ -1,70 +1,100 @@
> [...]
> +    [ (lib.cmakeBool "BUILD_METAL" withMetal) ]
> +    [ (lib.cmakeBool "BUILD_MPCD" withMpcd) ]
> +
> +    [ (lib.cmakeBool "BUILD_TESTING" finalAttrs.doCheck) ]
> +
> +    [ (lib.cmakeBool "ENABLE_MPI" withMpi) ]
> +    (lib.optional withMpi (lib.cmakeFeature "MPI_HOME" "${lib.getDev mpi}"))
> +  ];

@SuperSandro2000 same behavior confirmed with an isolated run on nixpkgs-review-gha. Going to revert. Seems there’s some cmake stdenv issue that causes flags not to propagate to build.

---

## :x: `nixpkgs-review` result for [#579046](https://github.com/NixOS/nixpkgs/pull/579046)

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`c28ca54`](https://github.com/Defelo/nixpkgs-review-gha/commit/c28ca54ed1671ec15dbe3bee1313d65117b09bd1))

Command: `nixpkgs-review pr 579046`
Commit: [`ecc1e4b88b310ddf51ece3782d3e26a42ac99a1d`](https://github.com/NixOS/nixpkgs/commit/ecc1e4b88b310ddf51ece3782d3e26a42ac99a1d) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/ecc1e4b88b310ddf51ece3782d3e26a42ac99a1d..pull/579046/head))
Merge: [`6be9aac8910671db3fdf18389b2c18a42abd2395`](https://github.com/NixOS/nixpkgs/commit/6be9aac8910671db3fdf18389b2c18a42abd2395)

Logs: https://github.com/debtquity/nixpkgs-review-gha/actions/runs/40554128419/attempts/1

---
### `x86_64-linux`

  :x: 8 packages failed to build:

- python313Packages.hoomd-blue
- python313Packages.freud
- python313Packages.parsnip
- python314Packages.hoomd-blue
- python314Packages.freud
- python314Packages.parsnip
- python314Packages.mdtraj
- python313Packages.mdtraj

  :white_check_mark: 2 packages built:

- python313Packages.gsd
- python314Packages.gsd

---
### `aarch64-linux`

  :x: 8 packages failed to build:

- python313Packages.hoomd-blue
- python313Packages.parsnip
- python313Packages.freud
- python314Packages.hoomd-blue
- python314Packages.freud
- python314Packages.parsnip
- python313Packages.mdtraj
- python314Packages.mdtraj

  :white_check_mark: 2 packages built:

- python313Packages.gsd
- python314Packages.gsd

---
### `aarch64-darwin` (sandbox = true)

  :x: 8 packages failed to build:

- python313Packages.freud
- python313Packages.hoomd-blue
- python313Packages.mdtraj
- python313Packages.parsnip
- python314Packages.freud
- python314Packages.hoomd-blue
- python314Packages.mdtraj
- python314Packages.parsnip

  :white_check_mark: 2 packages built:

- python313Packages.gsd
- python314Packages.gsd
