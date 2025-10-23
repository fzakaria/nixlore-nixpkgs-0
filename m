From: "emilazy" <emilazy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] flang: update support and add flang-rt
Date: Thu, 23 Oct 2025 17:17:42 +0000
Message-ID: <452306.rc2456209811@nixpkgs.nixlore.dev>
In-Reply-To: <452306.patch.7e8258d3af32@nixpkgs.nixlore.dev>
References: <452306@nixpkgs.nixlore.dev> <452306.patch.7e8258d3af32@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/452306#discussion_r2456209811
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/llvm/common/flang/default.nix b/pkgs/development/compilers/llvm/common/flang/default.nix
> @@ -23,16 +25,25 @@ stdenv.mkDerivation (finalAttrs: {
> [...]
> -    chmod -R +w $out/llvm
> -  '';
> +  src =
> +    if monorepoSrc != null then
> +      runCommand "${finalAttrs.pname}-src-${finalAttrs.version}"
> +        {
> +          inherit (monorepoSrc) passthru;
> +        }

Why this change? I believe `monorepoSrc` is never `null` these days.
