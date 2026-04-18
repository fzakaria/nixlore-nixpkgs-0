From: "chuangzhu" <chuangzhu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/3]_ejabberd:_26.02_=E2=86=92_26.04?=
Date: Sat, 18 Apr 2026 00:44:34 +0000
Message-ID: <504293.rc3104128822@nixpkgs.nixlore.dev>
In-Reply-To: <504293@nixpkgs.nixlore.dev>
References: <504293@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/504293#discussion_r3104128822
X-GitHub-Login: chuangzhu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ej/ejabberd/update.sh b/pkgs/by-name/ej/ejabberd/update.sh
> @@ -8,17 +8,17 @@ version=$(curl -s ${GITHUB_TOKEN:+-u ":$GITHUB_TOKEN"} \
> [...]
>      echo "New version same as old version, nothing to do." >&2
>      exit 0
>  fi
>  
>  update-source-version ejabberd "$version"
>  
> -sqlite=$(nix-build . -A sqlite.dev --no-link)
> +sqlite="$(nix-build . -A sqlite.dev --no-link)"

That's another "why bother" for 2 reasons:

- Word splitting in shells doesn't happen on the command substitution on the right hand side of an assignment. It's one of the few cases where quoting isn't needed.
- Nix store paths never contain spaces
