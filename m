From: "Stebalien" <Stebalien@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] bogofilter: split into bogofilter-db and bogofilter-sqlite; fix bogoupgrade
Date: Wed, 04 Feb 2026 15:45:44 +0000
Message-ID: <486691.rc2764679231@nixpkgs.nixlore.dev>
In-Reply-To: <486691.patch.c1a2de4bdd0f@nixpkgs.nixlore.dev>
References: <486691@nixpkgs.nixlore.dev> <486691.patch.c1a2de4bdd0f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/486691#discussion_r2764679231
X-GitHub-Login: Stebalien
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/bo/bogofilter/package.nix b/pkgs/by-name/bo/bogofilter/package.nix
> @@ -1,13 +1,17 @@
> [...]
> +  database ? pkgs.db,
>  }:
>  
> +let
> +  dbName = lib.getName database;
> +in
>  stdenv.mkDerivation (finalAttrs: {
>    pname = "bogofilter";

should the name be `bogofilter-${dbName}`? I'm copying this approach from `fceaux` so I didn't append the database type, but I'm not sure what the convention here is.
