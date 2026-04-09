From: "LeSuisse" <LeSuisse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mysql80: drop
Date: Thu, 09 Apr 2026 11:29:51 +0000
Message-ID: <507865.rc3057462025@nixpkgs.nixlore.dev>
In-Reply-To: <507865.rc3052030410@nixpkgs.nixlore.dev>
References: <507865@nixpkgs.nixlore.dev> <507865.rc3052030410@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/507865#discussion_r3057462025
X-GitHub-Login: LeSuisse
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

Yeah the whole thing is a bit weird and seems to already miss some situations (e.g. the use of MySQL Percona Server). I think it is fine to keep as is in this PR since it is dedicated to the MySQL 8.0 removal and handle the cleanup in a dedicated PR.
