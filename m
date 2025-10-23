From: "emilazy" <emilazy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] pkgs/development/compilers/llvm: use makeScopeWithSplicing
Date: Thu, 23 Oct 2025 14:38:27 +0000
Message-ID: <445668.rc2455379407@nixpkgs.nixlore.dev>
In-Reply-To: <445668.patch.2d6ca409d6a1@nixpkgs.nixlore.dev>
References: <445668@nixpkgs.nixlore.dev> <445668.patch.2d6ca409d6a1@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/445668#discussion_r2455379407
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/llvm/common/default.nix b/pkgs/development/compilers/llvm/common/default.nix
> @@ -383,126 +393,103 @@ let
> [...]
> +        # Use clang due to "gnu::naked" not working on aarch64.
> +        # Issue: https://gcc.gnu.org/bugzilla/show_bug.cgi?id=77882
> +        stdenv = overrideCC stdenv buildLlvmPackages.clangNoLibcNoRt;
> +        cmake =
> +          if stdenv.targetPlatform.libc == "llvm" then buildPackages.cmakeMinimal else buildPackages.cmake;
> +        python3 =
> +          if stdenv.targetPlatform.libc == "llvm" then
> +            buildPackages.python3Minimal

(This explicit `buildPackages` use is a bit screwy – these are used in `nativeBuildInputs` anyway, so this just breaks splicing for seemingly no reason. However, this is a pre‐existing problem, of course; I’m just noting it here as I pore over the cross stuff here.)
