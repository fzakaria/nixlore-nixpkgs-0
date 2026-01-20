From: "SigmaSquadron" <SigmaSquadron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pince: init at 0.4.5
Date: Tue, 20 Jan 2026 01:40:25 +0000
Message-ID: <475728.rc2706467637@nixpkgs.nixlore.dev>
In-Reply-To: <475728.patch.170a204e34cb@nixpkgs.nixlore.dev>
References: <475728@nixpkgs.nixlore.dev> <475728.patch.170a204e34cb@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/475728#discussion_r2706467637
X-GitHub-Login: SigmaSquadron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/pi/pince/package.nix b/pkgs/by-name/pi/pince/package.nix
> @@ -0,0 +1,186 @@
> [...]
> +  gdb,
> +  qt6,
> +  gtk3,
> +  gobject-introspection,
> +}:
> +
> +let
> +  libptrscan = rustPlatform.buildRustPackage {

I think it makes sense to split this into its own derivation later on, as having it as an in-line `let..in` expression is bad for overridability.

Putting it inside the main python derivation and using `finalAttrs` also works.
