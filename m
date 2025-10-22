From: "gshipunov" <gshipunov@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] CubicSDR: fix build with cmake4
Date: Wed, 22 Oct 2025 22:20:50 +0000
Message-ID: <453901.rc2453480473@nixpkgs.nixlore.dev>
In-Reply-To: <453901.rc2451934613@nixpkgs.nixlore.dev>
References: <453901@nixpkgs.nixlore.dev> <453901.rc2451934613@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/453901#discussion_r2453480473
X-GitHub-Login: gshipunov
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/cu/cubicsdr/package.nix b/pkgs/by-name/cu/cubicsdr/package.nix
> @@ -53,7 +53,11 @@ stdenv.mkDerivation rec {
>      libX11
>    ];
>  
> -  cmakeFlags = [ "-DUSE_HAMLIB=ON" ] ++ lib.optional enableDigitalLab "-DENABLE_DIGITAL_LAB=ON";
> +  cmakeFlags = [
> +    "-DUSE_HAMLIB=ON"
> +    "-DCMAKE_POLICY_VERSION_MINIMUM=3.5"

Thanks for the pointers! See updated version
