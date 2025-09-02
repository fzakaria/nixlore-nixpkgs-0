From: "tnytown" <tnytown@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] opencascade-occt: add optional vtk dependency
Date: Tue, 02 Sep 2025 06:52:36 +0000
Message-ID: <433252.rc2315094756@nixpkgs.nixlore.dev>
In-Reply-To: <433252.rc2315078246@nixpkgs.nixlore.dev>
References: <433252@nixpkgs.nixlore.dev> <433252.rc2315078246@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/433252#discussion_r2315094756
X-GitHub-Login: tnytown
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/op/opencascade-occt/package.nix b/pkgs/by-name/op/opencascade-occt/package.nix
> @@ -13,16 +13,20 @@
> [...]
> +  # used in passthru.tests
> +  opencascade-occt,
> +}:
> +stdenv.mkDerivation (finalAttrs: {
>    pname = "opencascade-occt";
>    version = "7.8.1";
> -  commit = "V${builtins.replaceStrings [ "." ] [ "_" ] version}";
> +  commit = "V${builtins.replaceStrings [ "." ] [ "_" ] finalAttrs.version}";

Will do! I'd like to wrap up soon-ish since this and #433247 have been sitting in review for a while.
