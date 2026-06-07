From: "n0099" <n0099@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] dovecot: add mysql-config dependency
Date: Sun, 07 Jun 2026 23:17:41 +0000
Message-ID: <498421.rc3370258214@nixpkgs.nixlore.dev>
In-Reply-To: <498421.patch.6316ae4c30ec@nixpkgs.nixlore.dev>
References: <498421@nixpkgs.nixlore.dev> <498421.patch.6316ae4c30ec@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/498421#discussion_r3370258214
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

Should we replace all occurs of manually passing `libmysqlclient` to `{C,LD}FLAGS`: https://github.com/search?q=repo%3ANixOS%2Fnixpkgs%20%2F-(I%7CL)%5C%24%5C%7B.*libmysqlclient%2F&type=code with this `fake-mysql-config` in `nativeBuildInputs`?
