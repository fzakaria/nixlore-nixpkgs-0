From: "wfdewith" <wfdewith@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/kea: add option to include database CLI tools in PATH
Date: Sat, 17 Jan 2026 20:33:48 +0000
Message-ID: <480768.rc2701508292@nixpkgs.nixlore.dev>
In-Reply-To: <480768.rc2701231808@nixpkgs.nixlore.dev>
References: <480768@nixpkgs.nixlore.dev> <480768.rc2701231808@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/480768#discussion_r2701508292
X-GitHub-Login: wfdewith
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ke/kea/package.nix b/pkgs/by-name/ke/kea/package.nix
> @@ -20,13 +21,19 @@
>    krb5,
>    withMysql ? stdenv.buildPlatform.system == stdenv.hostPlatform.system,
>    libmysqlclient,
> +  mysql84,

That makes sense, but the reason I went with MySQL is that MariaDB complains that the `mysql` program name is deprecated: `mysql: Deprecated program name. It will be removed in a future release, use '/nix/store/a9g1cd2x7c1ajbjl9smbln3v2nl9kj5i-mariadb-server-11.4.8/bin/mariadb' instead`.
