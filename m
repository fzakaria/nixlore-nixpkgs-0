From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rerun: fix wasm --no-modules build failure
Date: Tue, 19 Aug 2025 18:54:16 +0000
Message-ID: <434890.rc2286077226@nixpkgs.nixlore.dev>
In-Reply-To: <434890.patch.a0c17836f0b4@nixpkgs.nixlore.dev>
References: <434890@nixpkgs.nixlore.dev> <434890.patch.a0c17836f0b4@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/434890#discussion_r2286077226
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/re/rerun/package.nix b/pkgs/by-name/re/rerun/package.nix
> @@ -31,7 +32,17 @@
>      "map_view"
>    ],
>  }:
> +let
> +  clang-unwrapped = llvmPackages.clang-unwrapped;
> +  libclang = llvmPackages.libclang.lib;

Why setting `libclang = libclang.lib` and but `clang-unwrapped = clang-unwrapped`? Maybe make it more consistent?
