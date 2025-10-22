From: "Sigmanificient" <Sigmanificient@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] CubicSDR: fix build with cmake4
Date: Wed, 22 Oct 2025 12:33:49 +0000
Message-ID: <453901.rc2451934613@nixpkgs.nixlore.dev>
In-Reply-To: <453901.patch.4704a316771e@nixpkgs.nixlore.dev>
References: <453901@nixpkgs.nixlore.dev> <453901.patch.4704a316771e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/453901#discussion_r2451934613
X-GitHub-Login: Sigmanificient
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

This is a bit of a last resort option, cant we get it building uising a `substituteInPlace` instead, replacing `cmake_minimum_required (VERSION 2.8.12)` with `cmake_minimum_required (VERSION 3.10)`?
