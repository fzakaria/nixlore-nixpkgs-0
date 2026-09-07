From: "booxter" <booxter@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 000/100] swift: 5.10.1 -> 6.2.4
Date: Mon, 07 Sep 2026 19:10:06 +0000
Message-ID: <557896.rc3952139852@nixpkgs.nixlore.dev>
In-Reply-To: <557896.patch.aadf094af612@nixpkgs.nixlore.dev>
References: <557896@nixpkgs.nixlore.dev> <557896.patch.aadf094af612@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/557896#discussion_r3952139852
X-GitHub-Login: booxter
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/swift/by-name/ll/llvmPackages/package.nix b/pkgs/development/compilers/swift/by-name/ll/llvmPackages/package.nix
> @@ -0,0 +1,172 @@
> [...]
> +          # which nulls out these attrs and sets `doCheck` to false.
> +          lib.optionalAttrs (old.pname != "llvm-manpages") {
> +            patches = (old.patches or [ ]) ++ [
> +              # Ensure the LLVM module cache is in a writable location during builds.
> +              ./patches/llvm/module-cache.patch
> +            ];
> +            doCheck = false; # TODO: fix fork-specific tests that fail due to, e.g., not finding `libLLVM.dylib` during the test
> +            postInstall = (old.postInstall or [ ]) + ''

(nit) This still (syntactically) adds a string to a list.
