From: "booxter" <booxter@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] buildMozillaMach: switch back to llvm_21 for aarch64-darwin
Date: Sun, 16 Nov 2025 22:36:40 +0000
Message-ID: <462094.rc2532289161@nixpkgs.nixlore.dev>
In-Reply-To: <462094.rc2532100706@nixpkgs.nixlore.dev>
References: <462094@nixpkgs.nixlore.dev> <462094.rc2532100706@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/462094#discussion_r2532289161
X-GitHub-Login: booxter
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

I was struggling to generate the hash because, for some reason, the usual approach to leave it as an empty string and let `nix build` print out the desired hash wasn't working. And looks like the tool I used to generate the hash was not satisfactory either. :(

Will update.
