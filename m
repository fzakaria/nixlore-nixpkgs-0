From: "6543" <6543@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mysql80: drop
Date: Wed, 08 Apr 2026 14:28:50 +0000
Message-ID: <507865.rc3052030410@nixpkgs.nixlore.dev>
In-Reply-To: <507865.patch.b6fe5a9ce2e0@nixpkgs.nixlore.dev>
References: <507865@nixpkgs.nixlore.dev> <507865.patch.b6fe5a9ce2e0@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/507865#discussion_r3052030410
X-GitHub-Login: 6543
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/databases/mysql.nix b/nixos/modules/services/databases/mysql.nix
> @@ -9,7 +9,7 @@ let
>    cfg = config.services.mysql;
>  
>    isMariaDB = lib.getName cfg.package == lib.getName pkgs.mariadb;
> -  isOracle = lib.getName cfg.package == lib.getName pkgs.mysql80;
> +  isOracle = lib.getName cfg.package == lib.getName pkgs.mysql84;
>    # Oracle MySQL has supported "notify" service type since 8.0
>    hasNotify = isMariaDB || (isOracle && lib.versionAtLeast cfg.package.version "8.0");

i think with this all versions should always support notify ?

can we remove hasNotify and assume true case
