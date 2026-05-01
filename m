From: "rhelmot" <rhelmot@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] python3Packages.angr: 9.2.193 -> 9.2.197
Date: Fri, 01 May 2026 20:00:19 +0000
Message-ID: <487341.rc3174945477@nixpkgs.nixlore.dev>
In-Reply-To: <487341.patch.5ee8361fb645@nixpkgs.nixlore.dev>
References: <487341@nixpkgs.nixlore.dev> <487341.patch.5ee8361fb645@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/487341#discussion_r3174945477
X-GitHub-Login: rhelmot
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/angr/default.nix b/pkgs/development/python-modules/angr/default.nix
> @@ -27,32 +27,54 @@
> [...]
> -  build-system = [ setuptools ];
> +  cargoDeps = rustPlatform.fetchCargoVendor {
> +    inherit
> +      pname
> +      version
> +      src
> +      ;
> +    hash = "sha256-/IQCbZUVGV5WNzIIELr5tfFPOITUqHj+zp8FH2bAuCU=";

Can we do importCargoLock instead? There is a workspace Cargo.lock in the angr repo root. When I was doing the devel nix packaging, I found that for some strange reason, exactly one git dependency doesn't have a hash and needs to have it specified manually here, but I think that should change less frequently than the whole vendored deps hash...
