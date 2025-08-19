From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rerun: fix wasm --no-modules build failure
Date: Tue, 19 Aug 2025 07:49:46 +0000
Message-ID: <434890.rc2284426136@nixpkgs.nixlore.dev>
In-Reply-To: <434890.patch.a0c17836f0b4@nixpkgs.nixlore.dev>
References: <434890@nixpkgs.nixlore.dev> <434890.patch.a0c17836f0b4@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/434890#discussion_r2284426136
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/re/rerun/package.nix b/pkgs/by-name/re/rerun/package.nix
> @@ -93,12 +94,32 @@ rustPlatform.buildRustPackage (finalAttrs: {
> [...]
> +  # preBuild step doesn't use the correct llvm/clang tooling to build
> +  # the wasm code. These are taken from the following issue discussion
> +  # in the rust ring crate:
> +  # https://github.com/briansmith/ring/discussions/2581#discussioncomment-14096969
> +  AR = "${llvmPackages_18.llvm}/bin/llvm-ar";
> +  CC = "${llvmPackages_18.clang-unwrapped}/bin/clang";
> +  CXX = "${llvmPackages_18.clang-unwrapped}/bin/clang++";
> +  CC_wasm32_unknown_unknown = "${llvmPackages_18.clang-unwrapped}/bin/clang";

```suggestion
  CC_wasm32_unknown_unknown = lib.getExe llvmPackages_18.clang-unwrapped;
```
