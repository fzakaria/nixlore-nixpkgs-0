From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] ci: module maintainer review requests; nixos/modules: init `meta.teams`
Date: Fri, 06 Mar 2026 08:00:22 +0000
Message-ID: <488014.rc2894382221@nixpkgs.nixlore.dev>
In-Reply-To: <488014.patch.7fe44998ab73@nixpkgs.nixlore.dev>
References: <488014@nixpkgs.nixlore.dev> <488014.patch.7fe44998ab73@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/488014#discussion_r2894382221
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/ci/eval/compare/maintainers.nix b/ci/eval/compare/maintainers.nix
> @@ -1,70 +1,54 @@
> [...]
> +  # Files that were changed
> +  # Type: ListOf (Nixpkgs-root-relative path)
> +  changedFiles,
> +  # Attributes whose value was affected by the change
> +  # Type: ListOf (ListOf String)
> +  affectedAttrPaths,
> +
> +  pkgs ? import ../../.. {

This is the problem: This file is `callPackage`'d with the CI-pinned Nixpkgs version, meaning `pkgs` ends up being the CI-pinned Nixpkgs version, which happens to not include https://github.com/NixOS/nixpkgs/pull/484155. The reason I made `pkgs` an argument here is to be able to test this file, but I guess that backfired. Conclusion: Tests bad!!

We were kind of lucky that we happen to strike a CI-pinned Nixpkgs commit that fails, otherwise we might not have noticed. I believe there could also be other instances of the CI-pinned Nixpkgs being used when it shouldn't. I'll take a look later today about how to best avoid this here and elsewhere.
