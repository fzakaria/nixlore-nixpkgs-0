From: "attilaolah" <attilaolah@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.opendal: 0.46.0 -> 0.47.12
Date: Sun, 04 Oct 2026 19:07:05 +0000
Message-ID: <567447.rc4178916953@nixpkgs.nixlore.dev>
In-Reply-To: <567447.rc4177634467@nixpkgs.nixlore.dev>
References: <567447@nixpkgs.nixlore.dev> <567447.rc4177634467@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/567447#discussion_r4178916953
X-GitHub-Login: attilaolah
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/opendal/default.nix b/pkgs/development/python-modules/opendal/default.nix
> @@ -11,24 +11,28 @@
> [...]
>  buildPythonPackage (finalAttrs: {
>    pname = "opendal";
> -  version = "0.46.0";
> +  version = "0.47.10";
> +  # The OpenDAL core and Python bindings use independent versions.
> +  coreVersion = "0.59.3";
> +  hash = "sha256-pve2LwMtgfdRjC363eDp7Zz5YR09M3zHYBRgbDuDkKk=";
> +  cargoLockFile = ./Cargo.lock;

That was my intention, yes. Anyone who would want to override the version would likely need to also override the lockfile too. It is not enough to override `cargoDeps`, `postPatch` also includes a direct reference to the store path and would need to be overwritten.

That said, if the top-level attribute is not the right place, I'll revert this.
