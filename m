From: "NickCao" <NickCao@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] dovecot: add mysql-config dependency
Date: Fri, 27 Mar 2026 19:17:40 +0000
Message-ID: <498421.rc3002765157@nixpkgs.nixlore.dev>
In-Reply-To: <498421.patch.6316ae4c30ec@nixpkgs.nixlore.dev>
References: <498421@nixpkgs.nixlore.dev> <498421.patch.6316ae4c30ec@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/498421#discussion_r3002765157
X-GitHub-Login: NickCao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/do/dovecot/generic.nix b/pkgs/by-name/do/dovecot/generic.nix
> @@ -106,6 +107,20 @@ stdenv.mkDerivation (finalAttrs: {
> [...]
>  
> +  # When `MySQL` is used, the configure script uses `mysql_config` to obtain
> +  # the location of the headers and libraries. As `mysql_config` is ran during
> +  # the build it is part of `nativeBuildInputs`. However, in a cross environment
> +  # the `pkgsBuild` version of `mysql_config` outputs the build platform version
> +  # of the library and headers, which is wrong. Therefore, when doing a cross
> +  # build we directly insert the correct paths.
> +  preConfigure = lib.optionalString (withMySQL && stdenv.hostPlatform != stdenv.buildPlatform) ''

We should do this unconditionally, a good idea is to do the same as in pkgs/servers/monitoring/zabbix/proxy.nix, provide a fake mysql_config script.
