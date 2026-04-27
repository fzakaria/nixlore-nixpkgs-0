From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] intel-llvm: fix linking for consumers using strictDeps
Date: Mon, 27 Apr 2026 15:06:16 +0000
Message-ID: <513506.rc3148274718@nixpkgs.nixlore.dev>
In-Reply-To: <513506.rc3143159925@nixpkgs.nixlore.dev>
References: <513506@nixpkgs.nixlore.dev> <513506.rc3143159925@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/513506#discussion_r3148274718
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/in/intel-llvm/package.nix b/pkgs/by-name/in/intel-llvm/package.nix
> @@ -89,22 +89,23 @@ let
> [...]
> +        mkdir "$rsrc"
> +        echo "-resource-dir=$rsrc" >> $out/nix-support/cc-cflags
> +        ln -s "${lib.getLib self.unwrapped}/lib/clang/${self.llvmMajorVersion}/include" "$rsrc"
> +      '';
> +
> +      extraPackages =
> +        # We need to explicitly link to the dev package to get headers like sycl.hpp
> +        [ self.unwrapped.dev ]

Could you write a `TODO:` for yourself or maybe others, that explicitly states that cross compilation probably won't work, and that `targetPackages` probably has to be used? Probably you'd be able to extend that with more information, like that linked issue etc.
