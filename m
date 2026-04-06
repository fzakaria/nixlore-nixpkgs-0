From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] uutils-coreutils: 0.7.0 -> 0.8.0
Date: Mon, 06 Apr 2026 23:08:05 +0000
Message-ID: <507379.rc3042117651@nixpkgs.nixlore.dev>
In-Reply-To: <507379.rc3042114346@nixpkgs.nixlore.dev>
References: <507379@nixpkgs.nixlore.dev> <507379.rc3042114346@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/507379#discussion_r3042117651
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/uu/uutils-coreutils/package.nix b/pkgs/by-name/uu/uutils-coreutils/package.nix
> @@ -77,14 +77,18 @@ stdenv.mkDerivation (finalAttrs: {
> [...]
> +  ];
>  
>    env = {
>      CARGO_BUILD_TARGET = stdenv.hostPlatform.rust.rustcTargetSpec;
>    }
>    // lib.optionalAttrs selinuxSupport {
> -    SELINUX_INCLUDE_DIR = "${libselinux.dev}/include";
> +    SELINUX_INCLUDE_DIR = "${lib.getDev libselinux}/include";

It's more idiomatic, and it evaluates to the same path, so all good!
