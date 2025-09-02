From: "qbisi" <qbisi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] opencascade-occt: add optional vtk dependency
Date: Tue, 02 Sep 2025 06:45:08 +0000
Message-ID: <433252.rc2315078246@nixpkgs.nixlore.dev>
In-Reply-To: <433252.patch.205d89f72385@nixpkgs.nixlore.dev>
References: <433252@nixpkgs.nixlore.dev> <433252.patch.205d89f72385@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/433252#discussion_r2315078246
X-GitHub-Login: qbisi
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

Can we switch back to using rec, i will open a seperate pr to use finalAttrs and delete finalAttrs.commit.
