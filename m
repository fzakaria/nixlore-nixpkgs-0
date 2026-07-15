From: "alyssais" <alyssais@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] picolibc: use stdenvNoLibc + depsBuildBuild; top-level: picolibc as a libc; lib/systems: add picolibc
Date: Wed, 15 Jul 2026 18:43:14 +0000
Message-ID: <537028.rc3589910145@nixpkgs.nixlore.dev>
In-Reply-To: <537028.patch.f990cb5abf24@nixpkgs.nixlore.dev>
References: <537028@nixpkgs.nixlore.dev> <537028.patch.f990cb5abf24@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/537028#discussion_r3589910145
X-GitHub-Login: alyssais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/pi/picolibc/package.nix b/pkgs/by-name/pi/picolibc/package.nix
> @@ -111,6 +112,10 @@ stdenv.mkDerivation (finalAttrs: {
>      hash = "sha256-djOZKkinsaaYD4tUEA6mKdo+5em0GP1/+rI0mIm7Vs8=";
>    };
>  
> +  depsBuildBuild = [
> +    buildPackages.stdenv.cc
> +  ];

This looks right now, but I think it's in the wrong commit?  The commit message doesn't mention this change, at least.
