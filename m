From: "chillcicada" <chillcicada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] libmysqlclient: move .so to /lib folder for compatibility with nix-ld
Date: Tue, 07 Oct 2025 12:08:07 +0000
Message-ID: <446597.rc2410406185@nixpkgs.nixlore.dev>
In-Reply-To: <446597.patch.ff0cfc55c4ac@nixpkgs.nixlore.dev>
References: <446597@nixpkgs.nixlore.dev> <446597.patch.ff0cfc55c4ac@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/446597#discussion_r2410406185
X-GitHub-Login: chillcicada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/sql/mariadb/connector-c/default.nix b/pkgs/servers/sql/mariadb/connector-c/default.nix
> @@ -82,6 +82,12 @@ stdenv.mkDerivation {
>      ln -sv mariadb_version.h $dev/include/mariadb/mysql_version.h
>      ln -sv libmariadb.pc $dev/lib/pkgconfig/mysqlclient.pc
>      install -Dm644 include/ma_config.h $dev/include/mariadb/my_config.h
> +    # The dynamically loaded library must be found directly inside /lib
> +    # This is necessary for nix-ld to work properly
> +    # https://github.com/nix-community/nix-ld
> +    ln -sv $out/lib/mysql/*.so $out/lib

consider using `ln -sv $out/lib/mariadb/*.so* $out/lib` instead of hard-coded version number
