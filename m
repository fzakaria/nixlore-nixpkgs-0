From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [staging-next] systemd: new musl patchset for 258
Date: Sun, 12 Oct 2025 15:50:39 +0000
Message-ID: <451274.rc2424421802@nixpkgs.nixlore.dev>
In-Reply-To: <451274.patch.4b1c77fd4e51@nixpkgs.nixlore.dev>
References: <451274@nixpkgs.nixlore.dev> <451274.patch.4b1c77fd4e51@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/451274#discussion_r2424421802
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/systemd/default.nix b/pkgs/os-specific/linux/systemd/default.nix
> @@ -262,55 +262,36 @@ stdenv.mkDerivation (finalAttrs: {
> [...]
> -      })
> -      (fetchpatch {
> -        url = "https://gitlab.postmarketos.org/postmarketOS/systemd/-/commit/5760be33bd26d7e7c66a7294c5f6fd6c7044683f.patch";
> -        hash = "sha256-Om+OhGyZJfZNpbtMInm3vGagLbbtOY71fDMZXj6pbPY=";
> -      })
> -    ]
> -  );
> +  ++ lib.optionals stdenv.hostPlatform.isMusl [

It might still make sense to link to the PR, or wherever the patches  originate from.
