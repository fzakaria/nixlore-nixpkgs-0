From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] rustfs: init at 1.0.0-beta.9
Date: Mon, 25 May 2026 02:36:15 +0000
Message-ID: <523840.rc3295812412@nixpkgs.nixlore.dev>
In-Reply-To: <523840.patch.81b44d852745@nixpkgs.nixlore.dev>
References: <523840@nixpkgs.nixlore.dev> <523840.patch.81b44d852745@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/523840#discussion_r3295812412
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/tests/rustfs.nix b/nixos/tests/rustfs.nix
> @@ -0,0 +1,63 @@
> +{ pkgs, ... }:
> +
> +let
> +  accessKey = "BKIKJAA5BMMU2RHO6IBB";
> +  secretKey = "V7f1CwQqAcwo80UEIJEjc5gVQUSSx5ohQ9GSrr12";
> +
> +  rustfsPythonScript = pkgs.writeScript "rustfs-test.py" /* python */ ''
> +    #! ${pkgs.python3.withPackages (ps: [ ps.minio ])}/bin/python

Please use writePythonScript
