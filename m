From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] hyphen: Add more languages
Date: Fri, 09 Jan 2026 08:27:46 +0000
Message-ID: <433492.rc2675290386@nixpkgs.nixlore.dev>
In-Reply-To: <433492.patch.3030207ee869@nixpkgs.nixlore.dev>
References: <433492@nixpkgs.nixlore.dev> <433492.patch.3030207ee869@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/433492#discussion_r2675290386
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/hyphen/dictionaries.nix b/pkgs/development/libraries/hyphen/dictionaries.nix
> @@ -76,6 +77,53 @@ rec {
> [...]
>    # for the sources and to find the names of the README files
>  
> +  all = symlinkJoin {
> +    name = "hyphen-all";
> +    paths = [
> +      af_ZA
> +      be_BY
> +      bg_BG

Listing all the dicts manually is prone to errors for future additions. How about moving the attrset with all dicts into the `let` block and then doing something like `dicts // { all = symlinkJoin { ..., paths = lib.attrValues dicts; ... }`?
