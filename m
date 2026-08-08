From: "connor-grady" <connor-grady@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] stash: 0.29.1 -> 0.31.1
Date: Sat, 08 Aug 2026 06:38:37 +0000
Message-ID: <510274.rc3740186757@nixpkgs.nixlore.dev>
In-Reply-To: <510274.patch.b476aa4791f8@nixpkgs.nixlore.dev>
References: <510274@nixpkgs.nixlore.dev> <510274.patch.b476aa4791f8@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/510274#discussion_r3740186757
X-GitHub-Login: connor-grady
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/st/stash/update.sh b/pkgs/by-name/st/stash/update.sh
> @@ -0,0 +1,27 @@
> [...]
> +  "https://api.github.com/repos/stashapp/stash/git/ref/tags/$releaseTag")"
> +
> +appDate="$(date -d $releaseDate '+%Y-%m-%d %H:%M:%S')"
> +version="$(expr $releaseTag : 'v\(.*\)')"
> +gitHash="$(jq -r '.object.sha' <<< $tagInfo | cut -c-8)"
> +
> +sed -E -i "s/(appDate = \").*\";/\1$appDate\";/" $SCRIPT_DIR/package.nix
> +sed -E -i "s/(gitHash = \").*\";/\1$gitHash\";/" $SCRIPT_DIR/package.nix

These can be one invocation, and `$SCRIPT_DIR` should be quoted. Anchoring to the start of the line is also a good idea.

I think it is also worth asserting the result. Without that, a `sed` that matches nothing still exits 0, `nix-update` still succeeds, and you end up shipping a stale `gitHash` that nothing downstream catches.
```suggestion
sed -E -i \
  -e "s|^(  appDate = \").*(\";)$|\1$appDate\2|" \
  -e "s|^(  gitHash = \").*(\";)$|\1$gitHash\2|" \
  "$SCRIPT_DIR/package.nix"
  
grep -qxF "  appDate = \"$appDate\";" "$SCRIPT_DIR/package.nix"
grep -qxF "  gitHash = \"$gitHash\";" "$SCRIPT_DIR/package.nix"
```
