From: "Sigmanificient" <Sigmanificient@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] treewide: use nix-instantiate --eval --raw in update scripts
Date: Mon, 31 Aug 2026 21:37:47 +0000
Message-ID: <558426.rc3898604682@nixpkgs.nixlore.dev>
In-Reply-To: <558426@nixpkgs.nixlore.dev>
References: <558426@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/558426#discussion_r3898604682
X-GitHub-Login: Sigmanificient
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

i'm not sure about that one!
