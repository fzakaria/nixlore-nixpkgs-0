From: "Frontear" <Frontear@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] qq: fix update.sh
Date: Sat, 23 Aug 2025 16:39:31 +0000
Message-ID: <436230.rc2296193116@nixpkgs.nixlore.dev>
In-Reply-To: <436230.rc2296187480@nixpkgs.nixlore.dev>
References: <436230@nixpkgs.nixlore.dev> <436230.rc2296187480@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/436230#discussion_r2296193116
X-GitHub-Login: Frontear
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

Agreed. Also out of curiosity why aren't we using `nix-hash --type sha256 --to-sri <hash>` instead of the nix3 CLI? I know it's not really a big difference but tacking on the experimental features feels excessive when a simpler command will do.
