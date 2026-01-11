From: "yuyuyureka" <yuyuyureka@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] onnxruntime: 1.22.2 -> 1.23.1
Date: Sun, 11 Jan 2026 23:48:30 +0000
Message-ID: <450587.rc2680536049@nixpkgs.nixlore.dev>
In-Reply-To: <450587.patch.7dc4e470ad7d@nixpkgs.nixlore.dev>
References: <450587@nixpkgs.nixlore.dev> <450587.patch.7dc4e470ad7d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/450587#discussion_r2680536049
X-GitHub-Login: yuyuyureka
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/on/onnxruntime/package.nix b/pkgs/by-name/on/onnxruntime/package.nix
> @@ -262,21 +278,29 @@ effectiveStdenv.mkDerivation rec {
> [...]
> -      rocmPackages.rocblas
> -      rocmPackages.rocprim
> -      rocmPackages.rocrand
> -      rocmPackages.rocthrust
> -    ];
> -  };
> +  env =
> +    lib.optionalAttrs effectiveStdenv.cc.isClang {

This was just removed in #459965. Is it intended to re-add it?
