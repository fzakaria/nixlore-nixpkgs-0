From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] perfect_dark: un-vendor gzip; refactor derivation builder; add updateScript
Date: Sun, 07 Sep 2025 02:41:27 +0000
Message-ID: <440718.rc2328449110@nixpkgs.nixlore.dev>
In-Reply-To: <440718.rc2328443534@nixpkgs.nixlore.dev>
References: <440718@nixpkgs.nixlore.dev> <440718.rc2328443534@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/440718#discussion_r2328449110
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/pe/perfect_dark/package.nix b/pkgs/by-name/pe/perfect_dark/package.nix
> @@ -27,14 +28,20 @@ stdenv.mkDerivation (finalAttrs: {
> [...]
> +    hash = "sha256-naWE+oWgvrd4CSoBm6W4em60baTWn4uSnKbWh8WKPDM=";
> +
> +    postFetch = ''
> +      pushd $out
> +      rm tools/gzip
> +      rm -r tools/mkrom
> +      popd
> +    '';

Apparently not. The game launches just fine on my end, it may just be some internal tooling.
