From: "LeSuisse" <LeSuisse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] sing-box: support naive outbound
Date: Sun, 12 Apr 2026 16:12:35 +0000
Message-ID: <495515.rc3069713129@nixpkgs.nixlore.dev>
In-Reply-To: <495515.rc2871624293@nixpkgs.nixlore.dev>
References: <495515@nixpkgs.nixlore.dev> <495515.rc2871624293@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/495515#discussion_r3069713129
X-GitHub-Login: LeSuisse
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

Vendoring a pretty large chunk of Chromium still does not bring a lot of confidence. It is still makes pretty hard to determine if a vulnerability applies to it or not. Also `SagerNet/cronet-go` still uses a commit on the `cronet-go` branch of `SagerNet/naiveproxy`. https://github.com/SagerNet/naiveproxy/commit/3bee320812e2f1d31d41f6c5c471cd27ac53346d is not that branch.
