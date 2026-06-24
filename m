From: "B4dM4n" <B4dM4n@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] authentik: 2025.12.6 -> 2026.5.3
Date: Wed, 24 Jun 2026 07:30:21 +0000
Message-ID: <523484.rc3465308893@nixpkgs.nixlore.dev>
In-Reply-To: <523484.patch.8169ae0e9f09@nixpkgs.nixlore.dev>
References: <523484@nixpkgs.nixlore.dev> <523484.patch.8169ae0e9f09@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/523484#discussion_r3465308893
X-GitHub-Login: B4dM4n
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/au/authentik/package.nix b/pkgs/by-name/au/authentik/package.nix
> @@ -548,7 +472,31 @@ let
> [...]
> +    env = {
> +      PYO3_PYTHON = lib.getExe python;
> +      RUSTFLAGS = "--cfg tokio_unstable";
> +    };
> +
> +    cargoBuildFlags = cargoPackageFlags;
> +
> +    cargoTestFlags = cargoPackageFlags;

As far as I can tell, there are currently no tests, so setting `doCheck = false;` would save some compile-time (around 100s on my machine).
