From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.obstore: init at 0.9.1
Date: Mon, 09 Mar 2026 02:58:36 +0000
Message-ID: <450944.rc2902939205@nixpkgs.nixlore.dev>
In-Reply-To: <450944.rc2901766133@nixpkgs.nixlore.dev>
References: <450944@nixpkgs.nixlore.dev> <450944.rc2901766133@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/450944#discussion_r2902939205
X-GitHub-Login: dotlambda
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

`fetchCargoVendor` works out of the box. Please explain why you claimed otherwise.
