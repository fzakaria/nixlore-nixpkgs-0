From: "eljamm" <eljamm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.cryptoparser: clean up package from unwanted files
Date: Wed, 17 Sep 2025 12:42:34 +0000
Message-ID: <443724.rc2355387925@nixpkgs.nixlore.dev>
In-Reply-To: <443724.patch.71e5534ac5aa@nixpkgs.nixlore.dev>
References: <443724@nixpkgs.nixlore.dev> <443724.patch.71e5534ac5aa@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/443724#discussion_r2355387925
X-GitHub-Login: eljamm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/cryptoparser/default.nix b/pkgs/development/python-modules/cryptoparser/default.nix
> @@ -24,6 +25,14 @@ buildPythonPackage rec {
> [...]
>    };
>  
> +  patches = [
> +    # https://gitlab.com/coroner/cryptoparser/-/merge_requests/2
> +    (fetchpatch {
> +      url = "https://gitlab.com/coroner/cryptoparser/-/commit/512b5d6e30784594db46bcd0071d63da7065e478.patch";
> +      hash = "sha256-6NE7b1FRLfZNDysLUY2IC9FLNROW6j/cpubE0ix+h9c=";
> +    })

Do you think it would be better to vendor the patch since the MR isn't merged, yet (see [docs](https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md#vendoring-patches))? Else we can just `substituteInPlace` since the change is small.
