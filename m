From: "emilylange" <emilylange@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [staging-next] electron: fix LLVM 21+ build by backporting patch
Date: Tue, 23 Sep 2025 01:56:14 +0000
Message-ID: <445370.rc2370811026@nixpkgs.nixlore.dev>
In-Reply-To: <445370.r3255785569@nixpkgs.nixlore.dev>
References: <445370@nixpkgs.nixlore.dev> <445370.r3255785569@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/445370#discussion_r2370811026
X-GitHub-Login: emilylange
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

As it currently stands, this belongs in the `electron-source` expression and not `chromium`, because `electron` is the one building EOL `chromium` versions.

No worries, this policy is anything but obvious nor documented and may change in the future again.

You can look at #434962 and 283050e8c7ee88b1bc3d2614449ade12b01c63cd specifically how that could look like.

You might also want to rephrase your commit title to explicitly mention LLVM 21. E.g. something like `electron: fix build with LLVM 21`.
