From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] {tango-idl, tango-cpp, tango-database, jive}: init
Date: Wed, 03 Sep 2025 12:22:07 +0000
Message-ID: <435928.rc2318797954@nixpkgs.nixlore.dev>
In-Reply-To: <435928.patch.1b23d3eddfb4@nixpkgs.nixlore.dev>
References: <435928@nixpkgs.nixlore.dev> <435928.patch.1b23d3eddfb4@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/435928#discussion_r2318797954
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ta/tango-database/package.nix b/pkgs/by-name/ta/tango-database/package.nix
> @@ -0,0 +1,63 @@
> [...]
> +  ];
> +
> +  # their FindMySQL.cmake fails to find these libraries,
> +  # maybe because mariadb-connector-c puts its libraries into $out/lib/mariadb, not $out/lib ?
> +  cmakeFlags = [
> +    "-DMySQL_INCLUDE_DIR=${mariadb-connector-c.dev}/include/mysql"
> +    "-DMySQL_LIBRARY_DEBUG=${mariadb-connector-c}/lib/mariadb/libmariadb.so"
> +    "-DMySQL_LIBRARY_RELEASE=${mariadb-connector-c}/lib/mariadb/libmariadb.so"

I think we might not need mariadb-connector-c then in buildInputs
