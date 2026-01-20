From: "fabianhjr" <fabianhjr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [staging-next] rocmPackages.migraphx: fix abseil include
Date: Tue, 20 Jan 2026 02:39:06 +0000
Message-ID: <481835.rc2706553933@nixpkgs.nixlore.dev>
In-Reply-To: <481835.rc2706549965@nixpkgs.nixlore.dev>
References: <481835@nixpkgs.nixlore.dev> <481835.rc2706549965@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/481835#discussion_r2706553933
X-GitHub-Login: fabianhjr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/rocm-modules/migraphx/default.nix b/pkgs/development/rocm-modules/migraphx/default.nix
> @@ -147,7 +147,7 @@ stdenv.mkDerivation (finalAttrs: {
>    ];
>  
>    postPatch = ''
> -    export CXXFLAGS+=" -w -isystem${rocmlir}/include/rocmlir -I${half}/include -I${abseil-cpp}/include -I${hipblas-common}/include"
> +    export CXXFLAGS+=" -w -isystem${rocmlir}/include/rocmlir -I${half}/include -I${lib.getDev abseil-cpp}/include -I${hipblas-common}/include"

0 rebuild, succesfully built. Included the change in the commit of the PR, thanks for the review.
