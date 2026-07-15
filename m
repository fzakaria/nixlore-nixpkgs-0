From: "alyssais" <alyssais@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] picolibc: use stdenvNoLibc + depsBuildBuild; top-level: picolibc as a libc; lib/systems: add picolibc
Date: Wed, 15 Jul 2026 15:09:58 +0000
Message-ID: <537028.rc3588448581@nixpkgs.nixlore.dev>
In-Reply-To: <537028.rc3576616346@nixpkgs.nixlore.dev>
References: <537028@nixpkgs.nixlore.dev> <537028.rc3576616346@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/537028#discussion_r3588448581
X-GitHub-Login: alyssais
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

It might look like it's just working, but it's subtly doing the wrong thing.  The pkgsBuildBuild version of Meson has the wrong hostPlatform encoded in its setupHook.  Currently all this is used for is a FreeBSD check, but this would mean the wrong thing happens when cross compiling from FreeBSD (it may still build, but not with the intended flags), and once we start using that more broadly, it will break more broadly.  It is not correct to have Meson or Ninja in depsBuildBuild.
