From: "emilazy" <emilazy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] rocmPackages: 6.3.3 -> 6.4.3
Date: Sun, 14 Sep 2025 22:32:24 +0000
Message-ID: <427944.rc2347616862@nixpkgs.nixlore.dev>
In-Reply-To: <427944.patch.a9df0e86f645@nixpkgs.nixlore.dev>
References: <427944@nixpkgs.nixlore.dev> <427944.patch.a9df0e86f645@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/427944#discussion_r2347616862
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/rocm-modules/6/llvm/default.nix b/pkgs/development/rocm-modules/6/llvm/default.nix
> @@ -158,82 +180,114 @@ let
> [...]
> +      # Speeds up composable_kernel builds by ~4%
> +      # If this causes trouble in practice we can drop this. Set since 2025-03-24.
> +      "-march=skylake"
> +      "-mtune=znver3"
> +    ]
> +    ++ lib.optionals profilableStdenv [
> +      "-fno-omit-frame-pointer"
> +      "-momit-leaf-frame-pointer"

These are global defaults now.
