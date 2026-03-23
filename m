From: "redianthus" <redianthus@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ocamlPackages.malfunction: init at 0.7.1
Date: Mon, 23 Mar 2026 16:37:51 +0000
Message-ID: <501182.rc2976213009@nixpkgs.nixlore.dev>
In-Reply-To: <501182.rc2975804335@nixpkgs.nixlore.dev>
References: <501182@nixpkgs.nixlore.dev> <501182.rc2975804335@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/501182#discussion_r2976213009
X-GitHub-Login: redianthus
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/ocaml-modules/malfunction/default.nix b/pkgs/development/ocaml-modules/malfunction/default.nix
> @@ -0,0 +1,41 @@
> [...]
> +}:
> +
> +buildDunePackage (finalAttrs: {
> +  pname = "malfunction";
> +  version = "0.7.1";
> +
> +  src = fetchurl {
> +    url = "https://github.com/stedolan/malfunction/archive/refs/tags/v${finalAttrs.version}.tar.gz";

I think it's my fault, I asked to change to fetchurl because I remembered being asked to do it recently (sorry @4ever2).

So the idea is rather to use `fetchurl` for anything that was uploaded by hand and `fetchzip` for GitHub (or similar) generated tarballs ?
