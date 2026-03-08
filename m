From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.obstore: init at 0.9.1
Date: Sun, 08 Mar 2026 12:41:42 +0000
Message-ID: <450944.rc2901780753@nixpkgs.nixlore.dev>
In-Reply-To: <450944.rc2901766133@nixpkgs.nixlore.dev>
References: <450944@nixpkgs.nixlore.dev> <450944.rc2901766133@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/450944#discussion_r2901780753
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/obstore/default.nix b/pkgs/development/python-modules/obstore/default.nix
> @@ -0,0 +1,110 @@
> [...]
> +    hash = "sha256-1zMIcr36VrNX3GT4k7w4sIhAwQSWUuuomf73fnCwueY=";
> +  };
> +
> +  postPatch = ''
> +    ln -sf ${./Cargo.lock} Cargo.lock
> +  '';
> +
> +  cargoDeps = rustPlatform.importCargoLock {

Indeed. Unfortunately, for some projects, it's not possible to use `cargoHash`/`rustPlatform.fetchCargoVendor`.
