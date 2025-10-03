From: "ConnorBaker" <ConnorBaker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/99] cudaPackages: build redists from manifests and add CUDA 13
Date: Fri, 03 Oct 2025 18:05:24 +0000
Message-ID: <437723.rc2402867788@nixpkgs.nixlore.dev>
In-Reply-To: <437723.patch.218fe975b3b3@nixpkgs.nixlore.dev>
References: <437723@nixpkgs.nixlore.dev> <437723.patch.218fe975b3b3@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/437723#discussion_r2402867788
X-GitHub-Login: ConnorBaker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/cuda-modules/packages/cuda_compat.nix b/pkgs/development/cuda-modules/packages/cuda_compat.nix
> @@ -0,0 +1,31 @@
> [...]
> +    "libnvdla_runtime.so"
> +  ];
> +
> +  # `cuda_compat` only works on aarch64-linux, and only when building for Jetson devices.
> +  platformAssertions = [
> +    {
> +      message = "Trying to use cuda_compat on aarch64-linux targeting non-Jetson devices";
> +      assertion = flags.isJetsonBuild;

Need that documentation about when to use `flags.isJetsonBuild` and `backendStdenv.hasJetsonCapabilities` (or whatever it's called)
