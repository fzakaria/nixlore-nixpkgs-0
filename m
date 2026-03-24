From: "markuskowa" <markuskowa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.dscribe: fix numpy compatibility
Date: Tue, 24 Mar 2026 12:18:46 +0000
Message-ID: <502507.rc2981140042@nixpkgs.nixlore.dev>
In-Reply-To: <502507.rc2980368012@nixpkgs.nixlore.dev>
References: <502507@nixpkgs.nixlore.dev> <502507.rc2980368012@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/502507#discussion_r2981140042
X-GitHub-Login: markuskowa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/dscribe/default.nix b/pkgs/development/python-modules/dscribe/default.nix
> @@ -34,6 +35,14 @@ buildPythonPackage rec {
>      hash = "sha256-2JY24cR2ie4+4svVWC4rm3Iy6Wfg0n2vkINz032kPWc=";
>    };
>  
> +  patches = [
> +    # Fixes numpy compatibility
> +    (fetchpatch {
> +      url = "https://patch-diff.githubusercontent.com/raw/SINGROUP/dscribe/pull/162.patch";

The general guideline is to set the "name" attribute in fetchpatch -> is more descriptive and self documenting + the patch has a proper file name in the nix store path instead of "hash.patch".
E.g., here 
```
name = "numpy-compatibility";
```
