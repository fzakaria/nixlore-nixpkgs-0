From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cef-binary: 141.0.7 -> 142.0.10
Date: Sun, 23 Nov 2025 03:12:39 +0000
Message-ID: <462117.rc2553725229@nixpkgs.nixlore.dev>
In-Reply-To: <462117.rc2553721565@nixpkgs.nixlore.dev>
References: <462117@nixpkgs.nixlore.dev> <462117.rc2553721565@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/462117#discussion_r2553725229
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ce/cef-binary/update.sh b/pkgs/by-name/ce/cef-binary/update.sh
> @@ -30,14 +30,5 @@ update_nix_value version "$cef_version"
> [...]
> -for platform in "${platforms[@]}"; do
> -    read -r system arch <<< "$platform"
> -    url="https://cef-builds.spotifycdn.com/cef_binary_${cef_version}+g${git_revision}+chromium-${chromium_version}_linux${arch}_minimal.tar.bz2"
> -    hash=$(nix --extra-experimental-features nix-command hash convert --to sri --hash-algo sha256 "$(nix-prefetch-url --quiet "$url")")
> -    update-source-version cef-binary "$cef_version" "$hash" --system="$system" --ignore-same-version
> -done
> +nix-update pkgsCross.gnu64.cef-binary --version skip
> +nix-update pkgsCross.aarch64-multiplatform.cef-binary --version skip

However, nixpkgs-update is running on x64-linux, with no other architectures, and binfmt is not enabled. https://github.com/Mic92/nix-update/issues/479
