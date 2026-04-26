From: "kilyanni" <kilyanni@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] intel-llvm: fix linking for consumers using strictDeps
Date: Sun, 26 Apr 2026 15:51:56 +0000
Message-ID: <513506.rc3143739271@nixpkgs.nixlore.dev>
In-Reply-To: <513506.rc3143159925@nixpkgs.nixlore.dev>
References: <513506@nixpkgs.nixlore.dev> <513506.rc3143159925@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/513506#discussion_r3143739271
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

This will likely not work with cross, but at the moment the whole package is x86-64_linux exclusive already and doesn't work with cross. I'll revisit cross once I refactor the derivation to use standalone builds (as per RossComputerGuys original suggestions; I'm working on upstreaming relevant patches atm: https://github.com/intel/llvm/issues/21877)

LLVM derivation does something similar:

```
extraPackages = [ targetLlvmPackages.compiler-rt ];
```

And SYCL libs are a sort of logical equivalent to compiler-rt here.
