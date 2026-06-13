From: "GrimmTheShrimp" <GrimmTheShrimp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] supercollider: re-enable QtWebEngine and enable compiler optimizations
Date: Sat, 13 Jun 2026 21:08:36 +0000
Message-ID: <530004.rc3408610838@nixpkgs.nixlore.dev>
In-Reply-To: <530004.patch.e250f86e32fa@nixpkgs.nixlore.dev>
References: <530004@nixpkgs.nixlore.dev> <530004.patch.e250f86e32fa@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/530004#discussion_r3408610838
X-GitHub-Login: GrimmTheShrimp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/interpreters/supercollider/plugins/sc3-plugins.nix b/pkgs/development/interpreters/supercollider/plugins/sc3-plugins.nix
> @@ -25,10 +26,12 @@ stdenv.mkDerivation rec {
> [...]
>      supercollider
>      fftw
> +    fftwFloat # builds without this will return an error message about no FFTW3F-INCLUDE-DIR
>    ];
>  
>    cmakeFlags = [
>      "-DSC_PATH=${supercollider}/include/SuperCollider"
> +    "-DCMAKE_BUILD_TYPE=Release"

this one is unnecessary for the same reasons as the other one
```suggestion
```
