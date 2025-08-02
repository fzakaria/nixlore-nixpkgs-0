From: "dtomvan" <dtomvan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] etcd_3_6: init 3.6.4
Date: Sat, 02 Aug 2025 19:41:07 +0000
Message-ID: <430436.rc2249371272@nixpkgs.nixlore.dev>
In-Reply-To: <430436.r3081211041@nixpkgs.nixlore.dev>
References: <430436@nixpkgs.nixlore.dev> <430436.r3081211041@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/430436#discussion_r2249371272
X-GitHub-Login: dtomvan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/etcd/3_6/update.sh b/pkgs/servers/etcd/3_6/update.sh
> @@ -0,0 +1,74 @@
> [...]
> +    if [ $# -eq 1 ] && [ "$1" = "git" ]; then
> +        git switch -c "package-$ETCD_PKG_NAME-$LATEST_VERSION"
> +        git add "$ETCD_PATH"/default.nix
> +        git commit -m "$ETCD_PKG_NAME: $OLD_VERSION -> $LATEST_VERSION
> +
> +Release: https://github.com/etcd-io/etcd/releases/tag/$LATEST_TAG"
> +    fi
> +

This was probably already in the other update scripts, but I don't think this is needed as mic92/nix-update already has `--build`,`--test`,`--format`,`--commit` flags.
