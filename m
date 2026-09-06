From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.scikit-learn: backport fix for HTML repr performance
Date: Sun, 06 Sep 2026 20:51:55 +0000
Message-ID: <559933.rc3945233553@nixpkgs.nixlore.dev>
In-Reply-To: <559933.patch.2d1f56b6c1f8@nixpkgs.nixlore.dev>
References: <559933@nixpkgs.nixlore.dev> <559933.patch.2d1f56b6c1f8@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/559933#discussion_r3945233553
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/scikit-learn/default.nix b/pkgs/development/python-modules/scikit-learn/default.nix
> @@ -35,6 +36,16 @@ buildPythonPackage rec {
> [...]
>  
> +  patches = [
> +    # Fix HTML display performance when user has many features
> +    # https://github.com/scikit-learn/scikit-learn/pull/34362
> +    # TODO: remove when updating to the next release.
> +    (fetchpatch {
> +      url = "https://github.com/scikit-learn/scikit-learn/commit/aeadb51af96556dd0f884c0037c9dc9993449538.patch";
> +      hash = "sha256-UCUwzSB8U/lcSuQieJ92h6qmyVtiPyGxNwuSZjN/XJE=";

Hash needs to be updated.
```
┃ error: hash mismatch in fixed-output derivation '/nix/store/bi26g73mh61gdr9yja4rdz926rcm43v6-aeadb51af96556dd0f884c0037c9dc9993449538.patch.drv':
┃          specified: sha256-UCUwzSB8U/lcSuQieJ92h6qmyVtiPyGxNwuSZjN/XJE=
┃             got:    sha256-J7igLpK8pdcbgMwxFqaAGDEwm87VrLHb+ckg/pEh6IY=
```
