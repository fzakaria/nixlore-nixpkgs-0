From: "qbisi" <qbisi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] opencascade-occt: add optional vtk dependency
Date: Thu, 14 Aug 2025 05:27:09 +0000
Message-ID: <433252.rc2275479477@nixpkgs.nixlore.dev>
In-Reply-To: <433252.patch.205d89f72385@nixpkgs.nixlore.dev>
References: <433252@nixpkgs.nixlore.dev> <433252.patch.205d89f72385@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/433252#discussion_r2275479477
X-GitHub-Login: qbisi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/op/opencascade-occt/package.nix b/pkgs/by-name/op/opencascade-occt/package.nix
> @@ -60,6 +60,8 @@ stdenv.mkDerivation rec {
>    NIX_CFLAGS_COMPILE = [ "-fpermissive" ];
>    cmakeFlags = [
>      "-DUSE_RAPIDJSON=ON"
> +    # Enable exception handling for release builds.
> +    "-DBUILD_RELEASE_DISABLE_EXCEPTIONS=OFF"

use lib.cmakeBool, can you help fixing USE_RAPIDJSON by adding another commit.
