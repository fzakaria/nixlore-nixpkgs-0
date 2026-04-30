From: "LunNova" <LunNova@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] casacpp, libsakura, python3Packages.{casaconfig,casatools,casatasks}: init; casacore: update build inputs
Date: Thu, 30 Apr 2026 20:04:52 +0000
Message-ID: <507670.rc3170555326@nixpkgs.nixlore.dev>
In-Reply-To: <507670.patch.b9f0120dd30e@nixpkgs.nixlore.dev>
References: <507670@nixpkgs.nixlore.dev> <507670.patch.b9f0120dd30e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/507670#discussion_r3170555326
X-GitHub-Login: LunNova
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ca/casacore/package.nix b/pkgs/by-name/ca/casacore/package.nix
> @@ -14,8 +14,33 @@
> [...]
> +  llvmPackages,
> +  mpiSupport ? false,
> +  adios2Support ? false,
> +  hdf5Support ? false,
>  }:
> -
> +let
> +  casacorePackages = {

This sort of thing can be kinda fragile to accidentally using two overrides of the same package in the closure but I don't have a concrete better suggestion
