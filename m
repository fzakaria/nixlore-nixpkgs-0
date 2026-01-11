From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] llvmPackages.libllvm: disable `getMacOSHostVersion` on LLVM < 21
Date: Sun, 11 Jan 2026 13:54:50 +0000
Message-ID: <478778.rc2679563388@nixpkgs.nixlore.dev>
In-Reply-To: <478778.rc2679433985@nixpkgs.nixlore.dev>
References: <478778@nixpkgs.nixlore.dev> <478778.rc2679433985@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/478778#discussion_r2679563388
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/llvm/common/llvm/default.nix b/pkgs/development/compilers/llvm/common/llvm/default.nix
> @@ -293,60 +293,34 @@ stdenv.mkDerivation (
> [...]
> +          # 88f041f3e05e26617856cc096d2e2864dfaa1c7b, but it’s too
> +          # painful to backport all the way.
> +          lib.optionalString
> +            (
> +              lib.versionOlder release_version "21"
> +              ||
> +                # Rebuild avoidance; TODO: clean up on `staging`.
> +                stdenv.hostPlatform.isx86

Maybe that's for easier auto-backport label?
