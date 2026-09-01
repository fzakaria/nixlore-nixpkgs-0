From: "hesiod" <hesiod@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] treewide: use nix-instantiate --eval --raw in update scripts
Date: Tue, 01 Sep 2026 08:22:36 +0000
Message-ID: <558426.rc3902188431@nixpkgs.nixlore.dev>
In-Reply-To: <558426.rc3898604682@nixpkgs.nixlore.dev>
References: <558426@nixpkgs.nixlore.dev> <558426.rc3898604682@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/558426#discussion_r3902188431
X-GitHub-Login: hesiod
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/pr/prometheus/update.sh b/pkgs/by-name/pr/prometheus/update.sh
> @@ -52,6 +52,9 @@ EOF
>  # Resolve pnpm hash first: the Go integration pulls in the assets, so a fake
>  # pnpmDepsHash makes that stage fail.
>  PNPM_DEPS_HASH=$(extractHash prometheus.assets.pnpmDeps)
> +||||||| parent of 25a7d8f9d9eb (treewide: use nix-instantiate --eval --raw in update scripts)
> +GO_HASH="$(nix-instantiate --eval --raw -A prometheus.vendorHash)"
> +VENDOR_HASH=$(extractVendorHash "$GO_HASH")

*vaguely yells at Git, even though it's entirely my fault*
err, thanks, fixed! ^^
