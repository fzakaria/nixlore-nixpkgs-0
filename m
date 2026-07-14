From: "lzcunt" <lzcunt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] picolibc: use stdenvNoLibc + depsBuildBuild; top-level: picolibc as a libc; lib/systems: add picolibc
Date: Tue, 14 Jul 2026 09:24:29 +0000
Message-ID: <537028.rc3577632485@nixpkgs.nixlore.dev>
In-Reply-To: <537028.rc3576616346@nixpkgs.nixlore.dev>
References: <537028@nixpkgs.nixlore.dev> <537028.rc3576616346@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/537028#discussion_r3577632485
X-GitHub-Login: lzcunt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/pi/picolibc/package.nix b/pkgs/by-name/pi/picolibc/package.nix
> @@ -111,7 +112,8 @@ stdenv.mkDerivation (finalAttrs: {
>      hash = "sha256-djOZKkinsaaYD4tUEA6mKdo+5em0GP1/+rI0mIm7Vs8=";
>    };
>  
> -  nativeBuildInputs = [
> +  depsBuildBuild = [
> +    buildPackages.stdenv.cc
>      meson
>      ninja

It seems to get its cross file. In my mlibc PR I'm able to cross compile to aarch64 and other architectures.
