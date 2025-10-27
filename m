From: "SomeoneSerge" <SomeoneSerge@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/99] cudaPackages: build redists from manifests and add CUDA 13
Date: Mon, 27 Oct 2025 19:30:06 +0000
Message-ID: <437723.rc2466842596@nixpkgs.nixlore.dev>
In-Reply-To: <437723.patch.2ee10f484a1f@nixpkgs.nixlore.dev>
References: <437723@nixpkgs.nixlore.dev> <437723.patch.2ee10f484a1f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/437723#discussion_r2466842596
X-GitHub-Login: SomeoneSerge
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/cuda-modules/packages/autoAddCudaCompatRunpath/package.nix b/pkgs/development/cuda-modules/packages/autoAddCudaCompatRunpath/package.nix
> @@ -6,24 +6,24 @@
> [...]
>  makeSetupHook {
>    name = "auto-add-cuda-compat-runpath-hook";
> -  propagatedBuildInputs = [ autoFixElfFiles ];
> +  propagatedBuildInputs = lib.optionals enableHook [ autoFixElfFiles ];
>  
>    substitutions = {
> -    libcudaPath = "${cuda_compat}/compat";
> +    libcudaPath = lib.optionalString enableHook "${cuda_compat}/compat";

Adding cuda compat hook to a derivation when it's not available used to trigger an error. It seems this would be no longer the case in this revision
