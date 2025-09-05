From: "emilazy" <emilazy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] intel-graphics-compiler: move opencl-clang into the package
Date: Fri, 05 Sep 2025 23:22:33 +0000
Message-ID: <440534.rc2326220991@nixpkgs.nixlore.dev>
In-Reply-To: <440534.r3191022053@nixpkgs.nixlore.dev>
References: <440534@nixpkgs.nixlore.dev> <440534.r3191022053@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/440534#discussion_r2326220991
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/op/opencl-clang/llvm/compiler-rt/default.nix b/pkgs/by-name/op/opencl-clang/llvm/compiler-rt/default.nix
> @@ -0,0 +1,107 @@
> [...]
> +    [
> +      ./X86-support-extension.patch # Add support for i486 i586 i686 by reusing i386 config
> +      # ld-wrapper dislikes `-rpath-link //nix/store`, so we normalize away the
> +      # extra `/`.
> +      ./normalize-var.patch
> +      # Fix build on armv6l
> +      ./armv6-no-ldrexd-strexd.patch
> +      ./gnu-install-dirs.patch

Probably not relevant if not for the split packages here.
