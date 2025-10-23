From: "emilazy" <emilazy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] pkgs/development/compilers/llvm: use makeScopeWithSplicing
Date: Thu, 23 Oct 2025 14:24:03 +0000
Message-ID: <445668.rc2455332261@nixpkgs.nixlore.dev>
In-Reply-To: <445668.patch.2d6ca409d6a1@nixpkgs.nixlore.dev>
References: <445668@nixpkgs.nixlore.dev> <445668.patch.2d6ca409d6a1@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/445668#discussion_r2455332261
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/llvm/common/default.nix b/pkgs/development/compilers/llvm/common/default.nix
> @@ -109,12 +105,23 @@ let
> [...]
> -      callPackage = newScope (tools // args // metadata);
> +      callPackage = llvmPackages.newScope (
> +        args
> +        // metadata
> +        // {
> +          buildLlvmTools = buildLlvmPackages;
> +          targetLlvm = targetLlvmPackages.llvm;
> +        }

I think this shouldn’t be required, per my other comment.
