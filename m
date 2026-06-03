From: "ethancedwards8" <ethancedwards8@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] antigravity-cli: clean up derivation and updateScript
Date: Wed, 03 Jun 2026 00:22:05 +0000
Message-ID: <527053.rc3345229006@nixpkgs.nixlore.dev>
In-Reply-To: <527053.rc3341005158@nixpkgs.nixlore.dev>
References: <527053@nixpkgs.nixlore.dev> <527053.rc3341005158@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/527053#discussion_r3345229006
X-GitHub-Login: ethancedwards8
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/an/antigravity-cli/update.sh b/pkgs/by-name/an/antigravity-cli/update.sh
> @@ -1,60 +1,28 @@
> [...]
> -    --source-key="sources.$system" \
> -    --system="$system"
> +for system in \
> +    x86_64-linux \
> +    aarch64-linux \
> +    x86_64-darwin \
> +    aarch64-darwin; do
> +    hash=$(nix --extra-experimental-features nix-command hash convert --to sri --hash-algo sha256 $(nix-prefetch-url $(nix-instantiate --eval -E "with import ./. {}; antigravity-cli.src.url" --system "$system" | tr -d '"')))

ah nice. thanks. will keep this in mind in the future.
