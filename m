From: "flashonfire" <flashonfire@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] matrix-authentication-service: fix cross compilation
Date: Thu, 14 May 2026 22:07:09 +0000
Message-ID: <518426.rc3244557809@nixpkgs.nixlore.dev>
In-Reply-To: <518426.rc3244277381@nixpkgs.nixlore.dev>
References: <518426@nixpkgs.nixlore.dev> <518426.rc3244277381@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/518426#discussion_r3244557809
X-GitHub-Login: flashonfire
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ma/matrix-authentication-service/package.nix b/pkgs/by-name/ma/matrix-authentication-service/package.nix
> @@ -75,21 +76,25 @@ rustPlatform.buildRustPackage (finalAttrs: {
> [...]
> -      # generic CC so aws-lc-sys doesn't misassign it.
> +      # We set the CC_<target> and CXX_<target> env vars for
> +      # both build and host so that the cc crate and aws-lc-sys can
> +      # find the right compilers, then unset generic CC/CXX to avoid misassignment.
>        export CC_${rustTargetUnderscore}=$CC
>        export CXX_${rustTargetUnderscore}=$CXX
> +      export CC_${buildTargetUnderscore}=${lib.getExe' buildPackages.stdenv.cc "cc"}
> +      export CXX_${buildTargetUnderscore}=${lib.getExe' buildPackages.stdenv.cc "c++"}

Already tested ! both x86_64 and cross x86_64 -> aarch64
should i run a nixpkgs-review ?
