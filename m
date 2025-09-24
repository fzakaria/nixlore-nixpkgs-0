From: "msgilligan" <msgilligan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] stirling-pdf: 1.2.0 -> 1.3.2
Date: Wed, 24 Sep 2025 15:12:11 +0000
Message-ID: <445032.rc2376135730@nixpkgs.nixlore.dev>
In-Reply-To: <445032.patch.df76426fdf65@nixpkgs.nixlore.dev>
References: <445032@nixpkgs.nixlore.dev> <445032.patch.df76426fdf65@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/445032#discussion_r2376135730
X-GitHub-Login: msgilligan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/st/stirling-pdf/package.nix b/pkgs/by-name/st/stirling-pdf/package.nix
> @@ -12,18 +13,24 @@ let
> [...]
>  
>    patches = [
>      # remove timestamp from the header of a generated .properties file
>      ./remove-props-file-timestamp.patch
> +    # Apply fix for building on macOS. Remove when updating the package next time.
> +    (fetchpatch2 {
> +      name = "normalize-path-in-ApplicationPropertiesLogicTest.patch";
> +      url = "https://github.com/Stirling-Tools/Stirling-PDF/commit/93fb62047a6ab85db63305c23dde5e5118e1ae2e.patch";

Much better than pulling from my PR.  Now I don't have to worry about deleting the branch 🤣
