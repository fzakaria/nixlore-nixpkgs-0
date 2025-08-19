From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rerun: fix wasm --no-modules build failure
Date: Tue, 19 Aug 2025 18:52:46 +0000
Message-ID: <434890.rc2286074284@nixpkgs.nixlore.dev>
In-Reply-To: <434890.patch.a0c17836f0b4@nixpkgs.nixlore.dev>
References: <434890@nixpkgs.nixlore.dev> <434890.patch.a0c17836f0b4@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/434890#discussion_r2286074284
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/re/rerun/package.nix b/pkgs/by-name/re/rerun/package.nix
> @@ -31,7 +32,17 @@
> [...]
> +  libclang = llvmPackages.libclang.lib;
> +  bintools-unwrapped = llvmPackages.bintools-unwrapped;
>  
> +  major-version = builtins.head (builtins.splitVersion clang-unwrapped.version);
> +
> +  # resource dir + builtins from the unwrapped clang
> +  resourceDir = "${clang-unwrapped.lib}/lib/clang/${major-version}";
> +  includeDir = "${libclang}/lib/clang/${major-version}/include";

This could go in a `let ... in` statement in the `env` below, making it more local.
