From: "pineapplehunter" <pineapplehunter@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] super-productivity: 18.5.0 -> 18.12.0
Date: Tue, 16 Jun 2026 01:18:57 +0000
Message-ID: <527809.rc3417547633@nixpkgs.nixlore.dev>
In-Reply-To: <527809.rc3417530769@nixpkgs.nixlore.dev>
References: <527809@nixpkgs.nixlore.dev> <527809.rc3417530769@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/527809#discussion_r3417547633
X-GitHub-Login: pineapplehunter
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/su/super-productivity/package.nix b/pkgs/by-name/su/super-productivity/package.nix
> @@ -69,22 +75,46 @@ buildNpmPackage rec {
> [...]
> -  nativeBuildInputs = [ copyDesktopItems ];
> +  nativeBuildInputs = lib.optionals stdenv.hostPlatform.isLinux [
> +    cargo
> +    copyDesktopItems
> +    pkg-config
> +    rustPlatform.cargoSetupHook
> +  ];
> +  buildInputs = lib.optionals stdenv.hostPlatform.isLinux [ wayland ];

You are right. I must have had them in for debugging or something. I will remove them.
