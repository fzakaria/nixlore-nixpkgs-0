From: "uku3lig" <uku3lig@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] reposilitePlugins.*: add pname
Date: Wed, 04 Feb 2026 07:37:07 +0000
Message-ID: <486696.rc2762619684@nixpkgs.nixlore.dev>
In-Reply-To: <486696.rc2761182856@nixpkgs.nixlore.dev>
References: <486696@nixpkgs.nixlore.dev> <486696.rc2761182856@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/486696#discussion_r2762619684
X-GitHub-Login: uku3lig
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/re/reposilite/plugins.nix b/pkgs/by-name/re/reposilite/plugins.nix
> @@ -18,9 +18,13 @@ makeScopeWithSplicing' {
> [...]
> -          { name, hash }:
> +          {
> +            name,
> +            hash,
> +          }:
>            let
>              inherit (reposilite) version;
> +            pname = name;

@jopejoe1 I took a look at repology and that doesn't seem to be the case? if you [search for reposilite](https://repology.org/projects/?search=reposilite), only the program itself shows up; if you look at [my maintainer page](https://repology.org/projects/?search=plugin&maintainer=hi%40uku.moe), you can see reposilite is only mentioned in the category field.

Therefore, I think it would make more sense to have a pname containing reposilite; there are a few instances in nixpkgs where it's already done like this (eg. fish plugins, eclipse plugins etc.)
