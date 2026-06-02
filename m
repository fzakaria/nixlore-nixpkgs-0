From: "AdrielVelazquez" <AdrielVelazquez@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] antigravity-cli: clean up derivation and updateScript
Date: Tue, 02 Jun 2026 12:03:19 +0000
Message-ID: <527053.rc3341005158@nixpkgs.nixlore.dev>
In-Reply-To: <527053.patch.c8f28011f474@nixpkgs.nixlore.dev>
References: <527053@nixpkgs.nixlore.dev> <527053.patch.c8f28011f474@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/527053#discussion_r3341005158
X-GitHub-Login: AdrielVelazquez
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

https://nix.dev/manual/nix/2.26/command-ref/new-cli/nix3-store-prefetch-file

Prefetch file returns both the hash and the file.
