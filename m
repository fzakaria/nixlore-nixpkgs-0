From: "Sigmanificient" <Sigmanificient@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] treewide: use nix-instantiate --eval --raw in update scripts
Date: Tue, 01 Sep 2026 20:14:17 +0000
Message-ID: <558426.rc3908030304@nixpkgs.nixlore.dev>
In-Reply-To: <558426@nixpkgs.nixlore.dev>
References: <558426@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/558426#discussion_r3908030304
X-GitHub-Login: Sigmanificient
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/pr/prometheus/update.sh b/pkgs/by-name/pr/prometheus/update.sh
> @@ -52,6 +52,8 @@ EOF
>  # Resolve pnpm hash first: the Go integration pulls in the assets, so a fake
>  # pnpmDepsHash makes that stage fail.
>  PNPM_DEPS_HASH=$(extractHash prometheus.assets.pnpmDeps)
> +GO_HASH="$(nix-instantiate --eval --raw -A prometheus.vendorHash)"
> +VENDOR_HASH=$(extractVendorHash "$GO_HASH")

well that still looks unused by the script? `VENDOR_HASH` is set on like `68`
