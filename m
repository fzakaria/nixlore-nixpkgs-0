From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] duplicati: add missing dependency (ngclient)
Date: Fri, 02 Jan 2026 23:56:09 +0000
Message-ID: <475704.rc2658561951@nixpkgs.nixlore.dev>
In-Reply-To: <475704.patch.0033813c4fdc@nixpkgs.nixlore.dev>
References: <475704@nixpkgs.nixlore.dev> <475704.patch.0033813c4fdc@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/475704#discussion_r2658561951
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/du/duplicati/update.sh b/pkgs/by-name/du/duplicati/update.sh
> @@ -22,7 +25,35 @@ DATE=$(echo "$TAG" | cut -d_ -f3)
>  HASH=$(nix-prefetch-github $OWNNER $REPO --rev "$TAG" |
>    jq -r '.hash')
>  
> +curl ${GITHUB_TOKEN:+" -u \":$GITHUB_TOKEN\""} -sL "https://raw.githubusercontent.com/$OWNNER/$REPO/$TAG/Duplicati/Server/webroot/ngclient/package.json" \

```suggestion
curl -sL "https://raw.githubusercontent.com/$OWNNER/$REPO/$TAG/Duplicati/Server/webroot/ngclient/package.json" \
```
the token is only relevant for the API IIRC
