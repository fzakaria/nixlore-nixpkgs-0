From: "CertainLach" <CertainLach@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] vllm: 0.16.0 -> 0.24.0
Date: Tue, 04 Aug 2026 14:04:37 +0000
Message-ID: <498040.rc3713247837@nixpkgs.nixlore.dev>
In-Reply-To: <498040.patch.6dbbac53efe3@nixpkgs.nixlore.dev>
References: <498040@nixpkgs.nixlore.dev> <498040.patch.6dbbac53efe3@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/498040#discussion_r3713247837
X-GitHub-Login: CertainLach
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/amd-aiter/default.nix b/pkgs/development/python-modules/amd-aiter/default.nix
> @@ -55,7 +55,7 @@ buildPythonPackage (finalAttrs: {
>  
>    postPatch = ''
>      rmdir 3rdparty/composable_kernel
> -    ln -sf ${rocmPackages.composable_kernel.src} 3rdparty/composable_kernel
> +    ln -sf ${rocmPackages.composable_kernel.src}/projects/composablekernel 3rdparty/composable_kernel

It might be better to add

```nix
passthru.composablekernel_src = "${finalAttrs.src}/projects/composablekernel";
```

To composable_kernel package

And refer to it here instead...
