From: "siraben" <siraben@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] openrocket: 23.09 -> 24.12
Date: Thu, 03 Sep 2026 12:17:44 +0000
Message-ID: <534150.rc3924416158@nixpkgs.nixlore.dev>
In-Reply-To: <534150.patch.6704a346c053@nixpkgs.nixlore.dev>
References: <534150@nixpkgs.nixlore.dev> <534150.patch.6704a346c053@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/534150#discussion_r3924416158
X-GitHub-Login: siraben
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/op/openrocket/package.nix b/pkgs/by-name/op/openrocket/package.nix
> @@ -65,10 +76,18 @@ stdenvNoCC.mkDerivation (finalAttrs: {
> [...]
> +      "i686-linux"
> +      "x86_64-linux"
> +      "aarch64-linux"
> +      "armv7l-linux"
> +      "armv6l-linux"
> +      "powerpc64le-linux"
> +      "riscv64-linux"
> +    ];

Please keep Darwin support. Add `__darwinAllowLocalNetworking = true;` for Gradle's cache to work and restore platforms as `platforms = jdk.meta.platforms;`.
