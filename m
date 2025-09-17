From: "OPNA2608" <OPNA2608@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.cryptolyzer: clean up package from unwanted files
Date: Wed, 17 Sep 2025 17:33:44 +0000
Message-ID: <443734.rc2356245930@nixpkgs.nixlore.dev>
In-Reply-To: <443734.patch.ed45aa092a07@nixpkgs.nixlore.dev>
References: <443734@nixpkgs.nixlore.dev> <443734.patch.ed45aa092a07@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/443734#discussion_r2356245930
X-GitHub-Login: OPNA2608
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/cryptolyzer/default.nix b/pkgs/development/python-modules/cryptolyzer/default.nix
> @@ -30,6 +31,14 @@ buildPythonPackage rec {
> [...]
>    };
>  
> +  patches = [
> +    # https://gitlab.com/coroner/cryptolyzer/-/merge_requests/4
> +    (fetchpatch {
> +      url = "https://gitlab.com/coroner/cryptolyzer/-/commit/5ba89bc0bcc23fc7e8cd3eefb2d78b5a63f4fc66.patch";
> +      hash = "sha256-G6ToCuWKSitDjmWQ6f4UqgnYItEUtFlsAbZPyxeRr8E=";
> +    })

Until the MR is merged and there is a commit that definitely exists in the upstream history, please vendor the patch as a file.

See the sections "Fetching patches" and "Vendoring patches" in: [`/pkgs/README.md`](https://github.com/NixOS/nixpkgs/blob/58f481134c4cb609305834818811341dfdb923cd/pkgs/README.md)
