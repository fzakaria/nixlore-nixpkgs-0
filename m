From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/mysql: rename mariadb exes due to deprecation
Date: Fri, 14 Nov 2025 16:27:22 +0000
Message-ID: <461420.rc2528140547@nixpkgs.nixlore.dev>
In-Reply-To: <461420.patch.5e25b9d9493b@nixpkgs.nixlore.dev>
References: <461420@nixpkgs.nixlore.dev> <461420.patch.5e25b9d9493b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/461420#discussion_r2528140547
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/databases/mysql.nix b/nixos/modules/services/databases/mysql.nix
> @@ -568,7 +573,7 @@ in
>          fi
>  
>          # The last two environment variables are used for starting Galera clusters
> -        exec ${cfg.package}/bin/mysqld --defaults-file=/etc/my.cnf ${mysqldOptions} $_WSREP_NEW_CLUSTER $_WSREP_START_POSITION
> +        exec ${cfg.package}/bin/${binaryPrefix}d --defaults-file=/etc/my.cnf ${mysqldOptions} $_WSREP_NEW_CLUSTER $_WSREP_START_POSITION

```suggestion
        exec ${lib.getExe' cfg.package (binaryPrefix+"d")} --defaults-file=/etc/my.cnf ${mysqldOptions} $_WSREP_NEW_CLUSTER $_WSREP_START_POSITION
```
