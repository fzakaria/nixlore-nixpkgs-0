From: "SomeoneSerge" <SomeoneSerge@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rerun: fix wasm --no-modules build failure
Date: Tue, 19 Aug 2025 12:20:37 +0000
Message-ID: <434890.rc2285082278@nixpkgs.nixlore.dev>
In-Reply-To: <434890.patch.a0c17836f0b4@nixpkgs.nixlore.dev>
References: <434890@nixpkgs.nixlore.dev> <434890.patch.a0c17836f0b4@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/434890#discussion_r2285082278
X-GitHub-Login: SomeoneSerge
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/re/rerun/package.nix b/pkgs/by-name/re/rerun/package.nix
> @@ -93,12 +94,32 @@ rustPlatform.buildRustPackage (finalAttrs: {
> [...]
>      pkg-config
>      protobuf
>      rustfmt
>      nasm
>    ];
>  
> +  # NOTE: Without setting these environment variables the web-viewer
> +  # preBuild step doesn't use the correct llvm/clang tooling to build

Hi, thank you for the fix!
What does "correct tooling" refer to exactly? You're simultaneously pinning the `llvmPackages` version and switching to using unwrapped `clang`. Do we know which of these changes are significant and why?
