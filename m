From: "nekohasekai" <nekohasekai@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] sing-box: support naive outbound
Date: Wed, 04 Mar 2026 05:39:50 +0000
Message-ID: <495515.rc2881941365@nixpkgs.nixlore.dev>
In-Reply-To: <495515.rc2871624293@nixpkgs.nixlore.dev>
References: <495515@nixpkgs.nixlore.dev> <495515.rc2871624293@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/495515#discussion_r2881941365
X-GitHub-Login: nekohasekai
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/cr/cronet-go/package.nix b/pkgs/by-name/cr/cronet-go/package.nix
> @@ -0,0 +1,95 @@
> [...]
> +    name = "llvmCcAndBintools";
> +    paths = [
> +      buildPackages.rustc.llvmPackages.llvm
> +      buildPackages.rustc.llvmPackages.stdenv.cc
> +    ];
> +  };
> +in
> +stdenvNoCC.mkDerivation (finalAttrs: {

> This seems to depends on a sub-module using some outdated parts of Chromium: https://github.com/SagerNet/naiveproxy/blob/2be061b6c2e9b316f75ec1e329e345406cd4c62d/CHROMIUM_VERSION
> 
> Upstream does not seem to have a proper maintenance strategy in place not the ability to keep up with Chromium. This is something that will have to work with untrusted/network traffic by design so depending on something that is outdated is going to be a liability. This package is not suitable for nixpkgs in his current state.

Naiveproxy is based on Chromium's net stack subset, while cronet-go is based only on naiveproxy and Chromium's cronet subset.

The latest version of the official cronet released on January 5, 2026 is 143.7445.x, so I don't think our code is outdated.

https://mvnrepository.com/artifact/org.chromium.net/cronet-embedded/versions
