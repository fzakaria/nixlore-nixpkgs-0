From: "6543" <6543@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/mysql: rename mariadb exes due to deprecation
Date: Fri, 14 Nov 2025 10:10:47 +0000
Message-ID: <461420.rc2526875585@nixpkgs.nixlore.dev>
In-Reply-To: <461420.patch.5e25b9d9493b@nixpkgs.nixlore.dev>
References: <461420@nixpkgs.nixlore.dev> <461420.patch.5e25b9d9493b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/461420#discussion_r2526875585
X-GitHub-Login: 6543
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/databases/mysql.nix b/nixos/modules/services/databases/mysql.nix
> @@ -13,6 +13,9 @@ let
>    # Oracle MySQL has supported "notify" service type since 8.0
>    hasNotify = isMariaDB || (isOracle && lib.versionAtLeast cfg.package.version "8.0");
>  
> +  isRenamedMariaDB = isMariaDB && lib.versionAtLeast cfg.package.version "10.5";
> +  exeNamePrefix = if isRenamedMariaDB then "mariadb" else "mysql";

```suggestion
  binaryPrefix = if isRenamedMariaDB then "mariadb" else "mysql";
```

as to be in same slang as https://github.com/6543-forks/nixpkgs/blob/6dbf7ad4f94a906a9050f2700e66290bce353f63/nixos/modules/services/backup/mysql-backup.nix#L12
