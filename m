From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] stellar-core: 27.1.0 -> 28.0.1
Date: Sun, 30 Aug 2026 00:31:17 +0000
Message-ID: <555071.rc3888071820@nixpkgs.nixlore.dev>
In-Reply-To: <555071.patch.4635afca5918@nixpkgs.nixlore.dev>
References: <555071@nixpkgs.nixlore.dev> <555071.patch.4635afca5918@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/555071#discussion_r3888071820
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/st/stellar-core/package.nix b/pkgs/by-name/st/stellar-core/package.nix
> @@ -146,7 +159,18 @@ stdenv.mkDerivation (finalAttrs: {
>  
>    enableParallelBuilding = true;
>  
> +  # The release profile uses fat LTO and a single codegen unit, which exceeds
> +  # typical aarch64 builder memory limits for the large final Rust crate. Build
> +  # it separately with the less memory-intensive codegen settings.
> +  preBuild = lib.optionalString stdenv.hostPlatform.isAarch64 ''

You are sure this is not an issue on an average end user x86_64 device?
