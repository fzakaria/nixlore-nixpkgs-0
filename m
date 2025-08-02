From: "superherointj" <superherointj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] etcd_3_6: init 3.6.4
Date: Sat, 02 Aug 2025 20:26:31 +0000
Message-ID: <430436.rc2249385269@nixpkgs.nixlore.dev>
In-Reply-To: <430436.rc2249371272@nixpkgs.nixlore.dev>
References: <430436@nixpkgs.nixlore.dev> <430436.rc2249371272@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/430436#discussion_r2249385269
X-GitHub-Login: superherointj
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

Are you sure this uses "mic92/nix-update"? My understanding is this is a custom script.

AFAIK the reason this is a custom script is because etcd has multiple components with a lifecycle of it's own.

I believe what you are referencing is a helper for maintainers for locally creating git commit messages automatically. This is not the same use case from "mic92/nix-update" because this is used apart from that. I usually use this by direct execution of script. The other etcd 3.5 update script is very like this.

Btw, thanks for reviewing the PR.
