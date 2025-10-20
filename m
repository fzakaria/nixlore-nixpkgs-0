From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] synergy: Bump CMake minimum required version
Date: Mon, 20 Oct 2025 17:47:34 +0000
Message-ID: <453865.rc2445704606@nixpkgs.nixlore.dev>
In-Reply-To: <453865.patch.506e185a33ab@nixpkgs.nixlore.dev>
References: <453865@nixpkgs.nixlore.dev> <453865.patch.506e185a33ab@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/453865#discussion_r2445704606
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/synergy/default.nix b/pkgs/applications/misc/synergy/default.nix
> @@ -48,11 +48,15 @@ stdenv.mkDerivation rec {
> [...]
>    postPatch = ''
>      substituteInPlace src/gui/src/SslCertificate.cpp \
> -      --replace 'kUnixOpenSslCommand[] = "openssl";' 'kUnixOpenSslCommand[] = "${openssl}/bin/openssl";'
> +      --replace-fail 'kUnixOpenSslCommand[] = "openssl";' 'kUnixOpenSslCommand[] = "${openssl}/bin/openssl";'
> +  ''
> +  + ''
> +    substituteInPlace CMakeLists.txt cmake/Version.cmake src/gui/CMakeLists.txt \
> +    --replace-fail "cmake_minimum_required (VERSION 3.4)" "cmake_minimum_required(VERSION 4.1)"

```suggestion
    --replace-fail "cmake_minimum_required (VERSION 3.4)" "cmake_minimum_required(VERSION 3.10)"
```
Is there an upstream patch for this?
