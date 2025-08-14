From: "tnytown" <tnytown@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] opencascade-occt: add optional vtk dependency
Date: Thu, 14 Aug 2025 00:27:25 +0000
Message-ID: <433252.rc2274922002@nixpkgs.nixlore.dev>
In-Reply-To: <433252.rc2273313403@nixpkgs.nixlore.dev>
References: <433252@nixpkgs.nixlore.dev> <433252.rc2273313403@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/433252#discussion_r2274922002
X-GitHub-Login: tnytown
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/op/opencascade-occt/package.nix b/pkgs/by-name/op/opencascade-occt/package.nix
> @@ -51,8 +58,19 @@ stdenv.mkDerivation rec {
> [...]
> +
>    NIX_CFLAGS_COMPILE = [ "-fpermissive" ];
> -  cmakeFlags = [ "-DUSE_RAPIDJSON=ON" ];
> +  cmakeFlags = [
> +    "-DUSE_RAPIDJSON=ON"
> +  ]
> +  # BUILD_RELEASE_DISABLE_EXCEPTIONS is ON by default
> +  ++ lib.optional enableExceptions "-DBUILD_RELEASE_DISABLE_EXCEPTIONS=OFF"

Sounds good, I didn't want to disturb existing packages and trigger a huge rebuild as freecad seems to be "working"
