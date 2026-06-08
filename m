From: "magicquark" <magicquark@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] dovecot: add mysql-config dependency
Date: Mon, 08 Jun 2026 05:55:44 +0000
Message-ID: <498421.rc3371074864@nixpkgs.nixlore.dev>
In-Reply-To: <498421.rc3370258214@nixpkgs.nixlore.dev>
References: <498421@nixpkgs.nixlore.dev> <498421.rc3370258214@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/498421#discussion_r3371074864
X-GitHub-Login: magicquark
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/do/dovecot/generic.nix b/pkgs/by-name/do/dovecot/generic.nix
> @@ -54,7 +55,20 @@
> [...]
> +      "$PKG_CONFIG" --cflags mysqlclient
> +    elif [ "$1" == "--libs" ]; then
> +      "$PKG_CONFIG" --libs mysqlclient
> +    else
> +      echo "fake_mysql_config: unsupported option: $1" >&2
> +      exit 1
> +    fi
> +  '';

I do not think so.

The reason that this `fake-mysql-config` is needed is two-fold:
1. 'dovecot' 2.3 explicitly requires `mysql_config`; replacing it with manually specified flags would require patching the `configure` file[^1].
2. The way that `libmysqlclient` is built/packaged means that when building in a cross environment, `mysql_config` emits build instead of host library paths.

[^1]: This was my first approach, but a prior reviewer suggested using the fake script instead.

For the packages listed in the search results, such as `cppdb`, `mysql_config` is not used, so explicitly setting the linker flag is sufficient. Because `libmysqlclient` is in `buildInputs`, the correct architecture-specific paths are provided during cross-compilation.

The only package in the list that I am uncertain of is `rPackages.RMySQL`.
