From: "LunNova" <LunNova@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [staging-next] electron: fix LLVM 21+ build by backporting patch
Date: Tue, 23 Sep 2025 02:10:23 +0000
Message-ID: <445370.rc2370823912@nixpkgs.nixlore.dev>
In-Reply-To: <445370.rc2370811026@nixpkgs.nixlore.dev>
References: <445370@nixpkgs.nixlore.dev> <445370.rc2370811026@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/445370#discussion_r2370823912
X-GitHub-Login: LunNova
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/browsers/chromium/common.nix b/pkgs/applications/networking/browsers/chromium/common.nix
> @@ -478,6 +478,10 @@ let
>        # staging-next will bump LLVM to 18, so we will be able to drop this soon.
>        ./patches/chromium-126-llvm-17.patch
>      ]
> +    ++ lib.optionals (!chromiumVersionAtLeast "139") [
> +      # Fix UB in histogram_macros_internal.h that is a compile error in LLVM 21+
> +      ./patches/fix-enum-out-of-range-ub.patch
> +    ]

Moved
