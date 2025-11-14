From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/mysql: rename mariadb exes due to deprecation
Date: Fri, 14 Nov 2025 16:27:00 +0000
Message-ID: <461420.rc2528138529@nixpkgs.nixlore.dev>
In-Reply-To: <461420.patch.5e25b9d9493b@nixpkgs.nixlore.dev>
References: <461420@nixpkgs.nixlore.dev> <461420.patch.5e25b9d9493b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/461420#discussion_r2528138529
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/databases/mysql.nix b/nixos/modules/services/databases/mysql.nix
> @@ -547,7 +550,9 @@ in
>          if isMariaDB then
>            ''
>              if ! test -e ${cfg.dataDir}/mysql; then
> -              ${cfg.package}/bin/mysql_install_db --defaults-file=/etc/my.cnf ${mysqldOptions}
> +              ${cfg.package}/bin/${
> +                if isRenamedMariaDB then "mariadb-install-db" else "mysql_install_db"
> +              } --defaults-file=/etc/my.cnf ${mysqldOptions}

```suggestion
              ${lib.getExe' cfg.package (if isRenamedMariaDB then "mariadb-install-db" else "mysql_install_db")} --defaults-file=/etc/my.cnf ${mysqldOptions}
```
please run the formatter to get the correct formatting 😅
