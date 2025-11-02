From: "LunNova" <LunNova@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] rocmPackages.llvm: remove workaround for LLVMgold-path.patch
Date: Sun, 02 Nov 2025 18:41:45 +0000
Message-ID: <457624.rc2484949587@nixpkgs.nixlore.dev>
In-Reply-To: <457624.rc2484032963@nixpkgs.nixlore.dev>
References: <457624@nixpkgs.nixlore.dev> <457624.rc2484032963@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/457624#discussion_r2484949587
X-GitHub-Login: LunNova
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/rocm-modules/6/llvm/default.nix b/pkgs/development/rocm-modules/6/llvm/default.nix
> @@ -213,12 +213,7 @@ let
> [...]
>    # Removes patches which either aren't desired, or don't apply against ROCm LLVM
> -  removeInapplicablePatches =
> -    x:
> -    (
> -      (lib.strings.hasSuffix "add-nostdlibinc-flag.patch" (baseNameOf x))
> -      || (lib.strings.hasSuffix "clang-at-least-16-LLVMgold-path.patch" (baseNameOf x))
> -    );
> +  removeInapplicablePatches = x: (lib.strings.hasSuffix "add-nostdlibinc-flag.patch" (baseNameOf x));

Dropped `removeInapplicablePatches`
