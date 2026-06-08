From: "n0099" <n0099@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] dovecot: add mysql-config dependency
Date: Mon, 08 Jun 2026 14:24:53 +0000
Message-ID: <498421.rc3373965510@nixpkgs.nixlore.dev>
In-Reply-To: <498421.rc3370258214@nixpkgs.nixlore.dev>
References: <498421@nixpkgs.nixlore.dev> <498421.rc3370258214@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/498421#discussion_r3373965510
X-GitHub-Login: n0099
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

> 1. would require patching the `configure` file

https://github.com/NixOS/nixpkgs/compare/43470394e836f60013dc717b267153f2f2fd8bba..be15f7a1fe8bb85cc8d43a3f210046d0565e9ff4#diff-965a8898b28641ddfafef77910d8afce5221fb4d48ea11e194e3dab9b4faf46aL110

> 2\. when building in a cross environment, `mysql_config` emits build instead of host library paths

Is it possible to patch `libmysqlclient` for fixing this?
