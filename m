From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rerun: fix wasm --no-modules build failure
Date: Tue, 19 Aug 2025 07:48:07 +0000
Message-ID: <434890.rc2284421735@nixpkgs.nixlore.dev>
In-Reply-To: <434890.patch.a0c17836f0b4@nixpkgs.nixlore.dev>
References: <434890@nixpkgs.nixlore.dev> <434890.patch.a0c17836f0b4@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/434890#discussion_r2284421735
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/re/rerun/package.nix b/pkgs/by-name/re/rerun/package.nix
> @@ -93,12 +94,32 @@ rustPlatform.buildRustPackage (finalAttrs: {
> [...]
> +  CXX = "${llvmPackages_18.clang-unwrapped}/bin/clang++";
> +  CC_wasm32_unknown_unknown = "${llvmPackages_18.clang-unwrapped}/bin/clang";
> +
> +  CLANG_MAJOR_VERSION = "18";
> +  CLANG_RESOURCE_DIR = "${llvmPackages_18.clang-unwrapped}/lib/clang/${CLANG_MAJOR_VERSION}";
> +  LIBCLANG_INCLUDE = "${llvmPackages_18.libclang.lib}/lib/clang/${CLANG_MAJOR_VERSION}/include";
> +  CFLAGS_wasm32_unknown_unknown = "-isystem ${LIBCLANG_INCLUDE} -resource-dir ${CLANG_RESOURCE_DIR}";
> +  CPPFLAGS = "-isystem ${LIBCLANG_INCLUDE} -resource-dir ${CLANG_RESOURCE_DIR}";

Can you nest all these in `env = { }` please?
