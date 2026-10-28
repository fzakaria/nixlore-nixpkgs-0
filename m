From: "sempiternal-aurora" <sempiternal-aurora@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] isabelle: 2025-2 -> 2026
Date: Wed, 28 Oct 2026 10:43:29 +0000
Message-ID: <579996.rc4399598112@nixpkgs.nixlore.dev>
In-Reply-To: <579996.patch.9eaff3b9b33c@nixpkgs.nixlore.dev>
References: <579996@nixpkgs.nixlore.dev> <579996.patch.9eaff3b9b33c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/579996#discussion_r4399598112
X-GitHub-Login: sempiternal-aurora
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/is/isabelle/package.nix b/pkgs/by-name/is/isabelle/package.nix
> @@ -171,8 +111,8 @@ stdenv.mkDerivation (finalAttrs: {
>  
>    sourceRoot = "${finalAttrs.dirname}${lib.optionalString stdenv.hostPlatform.isDarwin ".app"}";
>  
> -  doCheck = stdenv.hostPlatform.system != "aarch64-linux";
> -  checkPhase = "bin/isabelle build -v HOL-SMT_Examples";
> +  #doCheck = stdenv.hostPlatform.system != "aarch64-linux";

This will probably need to be changed to `stdenv.hostPlatform.isx86_64`, as z3 has been removed from everything but the x86 platforms as it's too old to compile on anything else.
