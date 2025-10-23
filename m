From: "emilazy" <emilazy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] pkgs/development/compilers/llvm: use makeScopeWithSplicing
Date: Thu, 23 Oct 2025 14:31:29 +0000
Message-ID: <445668.rc2455356962@nixpkgs.nixlore.dev>
In-Reply-To: <445668.patch.2d6ca409d6a1@nixpkgs.nixlore.dev>
References: <445668@nixpkgs.nixlore.dev> <445668.patch.2d6ca409d6a1@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/445668#discussion_r2455356962
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/llvm/common/default.nix b/pkgs/development/compilers/llvm/common/default.nix
> @@ -198,55 +208,54 @@ let
> [...]
>  
>        libcxxClang = wrapCCWith rec {
> -        cc = tools.clang-unwrapped;
> -        libcxx = targetLlvmLibraries.libcxx;
> -        extraPackages = [ targetLlvmLibraries.compiler-rt ];
> +        cc = llvmPackages.clang-unwrapped;
> +        libcxx = targetLlvmPackages.libcxx;
> +        extraPackages = [ targetLlvmPackages.compiler-rt ];

`extraPackages = [ self.compiler-rt ];` should Just Work here, as `cc-wrapper` puts them in `depsTargetTargetPropagated`:

```nix
  depsTargetTargetPropagated = optional (libcxx != null) libcxx ++ extraPackages;
```

Unfortunately it handles `libcxx` a little incorrectly, so I believe `libcxx = self.libcxx.__spliced.targetTarget;` would be required. I think that could be fixed by adjusting the definition of `libcxx_solib` to reference that instead, though I’m not sure whether we want to support passing in a non‐spliced `libcxx`, so definitely not any kind of blocker.
