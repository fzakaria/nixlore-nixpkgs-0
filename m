From: "philiptaron" <philiptaron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] qq: fix update.sh
Date: Sat, 23 Aug 2025 16:31:51 +0000
Message-ID: <436230.rc2296187480@nixpkgs.nixlore.dev>
In-Reply-To: <436230.patch.4926436444d2@nixpkgs.nixlore.dev>
References: <436230@nixpkgs.nixlore.dev> <436230.patch.4926436444d2@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/436230#discussion_r2296187480
X-GitHub-Login: philiptaron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/qq/qq/update.sh b/pkgs/by-name/qq/qq/update.sh
> @@ -15,7 +15,7 @@ darwin_url=$(jq -r .downloadUrl <<< "$darwin_payload")
>  darwin_hash=$(nix-prefetch-url $darwin_url)
> 
>  # use friendlier hashes
> -darwin_hash=$(nix --extra-experimental-features nix-command hash convert --to sri --hash-algo sha256 "$darwin_hash")
> +darwin_hash="sha256-$(nix hash to-base64 "sha256:$darwin_hash")"

This reverts (kind of) https://github.com/NixOS/nixpkgs/pull/421823

This change looks wrong to me.
