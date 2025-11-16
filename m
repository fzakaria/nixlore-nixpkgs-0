From: "yuyuyureka" <yuyuyureka@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] buildMozillaMach: switch back to llvm_21 for aarch64-darwin
Date: Sun, 16 Nov 2025 17:22:27 +0000
Message-ID: <462094.rc2532100706@nixpkgs.nixlore.dev>
In-Reply-To: <462094.r3470325341@nixpkgs.nixlore.dev>
References: <462094@nixpkgs.nixlore.dev> <462094.r3470325341@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/462094#discussion_r2532100706
X-GitHub-Login: yuyuyureka
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/llvm/common/llvm/default.nix b/pkgs/development/compilers/llvm/common/llvm/default.nix
> @@ -218,6 +218,20 @@ stdenv.mkDerivation (
> [...]
> +          # https://github.com/llvm/llvm-project/pull/167526
> +          #
> +          # It broke firefox when built with 21+:
> +          # https://github.com/NixOS/nixpkgs/issues/453372
> +          (
> +            fetchpatch {
> +              url = "https://github.com/llvm/llvm-project/commit/a314b3b401b5f9e6218d863bfcc29393e1b6f447.patch";
> +              hash = "sha256-NDtq+YKhja02Vlb+gXnVLvEzo8c2GK/ShOzv1t4m2pA=";

I can not reproduce this hash

```
error: hash mismatch in fixed-output derivation '/nix/store/0rix4cci0wnafnfzkd4nv47lhkmk4v9p-a314b3b401b5f9e6218d863bfcc29393e1b6f447.patch.drv':                       
           likely URL: https://github.com/llvm/llvm-project/commit/a314b3b401b5f9e6218d863bfcc29393e1b6f447.patch                             
            specified: sha256-NDtq+YKhja02Vlb+gXnVLvEzo8c2GK/ShOzv1t4m2pA=                                                                                              
                  got: sha256-gYvtkY+f/HNk6KjOmqSBrMEu5ewRrxJK1s93/LEMTtI=                                                                                              
        expected path: /nix/store/kiqlkhvpp48p3dr8s50c2dbijy87lbcf-a314b3b401b5f9e6218d863bfcc29393e1b6f447.patch                                                       
             got path: /nix/store/16afmw30z7f51av4hs1x5ay2scnbzr6p-a314b3b401b5f9e6218d863bfcc29393e1b6f447.patch
