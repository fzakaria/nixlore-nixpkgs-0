From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.scikit-learn: backport fix for HTML repr performance
Date: Sun, 06 Sep 2026 12:21:47 +0000
Message-ID: <559933.rc3943912090@nixpkgs.nixlore.dev>
In-Reply-To: <559933.patch.2d1f56b6c1f8@nixpkgs.nixlore.dev>
References: <559933@nixpkgs.nixlore.dev> <559933.patch.2d1f56b6c1f8@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/559933#discussion_r3943912090
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/scikit-learn/default.nix b/pkgs/development/python-modules/scikit-learn/default.nix
> @@ -35,6 +35,12 @@ buildPythonPackage rec {
>      hash = "sha256-iDMmaYnTpREBeKn64weDZ1Rgck0OHvsTsUkB0sZgxVc=";
>    };
>  
> +  patches = [
> +    # Fix HTML display performance when user has many features
> +    # https://github.com/scikit-learn/scikit-learn/pull/34362
> +    ./fix-html-repr-performance.patch

Have you tried `fetchpatch` instead of vendoring the patch?
