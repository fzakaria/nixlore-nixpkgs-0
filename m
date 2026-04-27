From: "kilyanni" <kilyanni@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] intel-llvm: fix linking for consumers using strictDeps
Date: Mon, 27 Apr 2026 15:13:23 +0000
Message-ID: <513506.rc3148324373@nixpkgs.nixlore.dev>
In-Reply-To: <513506.rc3143159925@nixpkgs.nixlore.dev>
References: <513506@nixpkgs.nixlore.dev> <513506.rc3143159925@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/513506#discussion_r3148324373
X-GitHub-Login: kilyanni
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

Sure! Added a note saying it doesn't support it and a more in-depth explanation in case anyone wants to pick that up before I get around to it
