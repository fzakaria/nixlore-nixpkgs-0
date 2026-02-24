From: "qbisi" <qbisi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tiledb: 2.28.1 -> 2.30.0
Date: Tue, 24 Feb 2026 05:22:55 +0000
Message-ID: <467424.rc2844578433@nixpkgs.nixlore.dev>
In-Reply-To: <467424.rc2838680901@nixpkgs.nixlore.dev>
References: <467424@nixpkgs.nixlore.dev> <467424.rc2838680901@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/467424#discussion_r2844578433
X-GitHub-Login: qbisi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ti/tiledb/package.nix b/pkgs/by-name/ti/tiledb/package.nix
> @@ -89,37 +69,39 @@ stdenv.mkDerivation (finalAttrs: {
> [...]
> -    spdlog
> +    c-blosc2
> +    capnproto
> +    catch2_3
> +    curl
> +    file
> +    libpng
> +    libpqxx

tiledb is broken now on darwin with this commit, which affect many downstream library like pdal/vtk. See also https://github.com/NixOS/nixpkgs/pull/491215. @onny can you explain why is libpqxx required, so i know how to fix the build on darwin.
