From: "Hythera" <Hythera@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] reposilitePlugins.*: add pname
Date: Wed, 04 Feb 2026 08:22:34 +0000
Message-ID: <486696.rc2762770304@nixpkgs.nixlore.dev>
In-Reply-To: <486696.rc2761182856@nixpkgs.nixlore.dev>
References: <486696@nixpkgs.nixlore.dev> <486696.rc2761182856@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/486696#discussion_r2762770304
X-GitHub-Login: Hythera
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

Setting `pname` should fix this. HaskellPackages or other plugins / package sets set their pname without the prefix but get prefixed in repology with `haskell:` as they are being pulled from the haskell package set. At least that's what should happpen from my understanding :)
