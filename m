From: "ConnorBaker" <ConnorBaker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/99] cudaPackages: build redists from manifests and add CUDA 13
Date: Fri, 03 Oct 2025 18:05:46 +0000
Message-ID: <437723.rc2402868755@nixpkgs.nixlore.dev>
In-Reply-To: <437723.patch.29ce05361722@nixpkgs.nixlore.dev>
References: <437723@nixpkgs.nixlore.dev> <437723.patch.29ce05361722@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/437723#discussion_r2402868755
X-GitHub-Login: ConnorBaker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/cuda-modules/packages/cuda_crt.nix b/pkgs/development/cuda-modules/packages/cuda_crt.nix
> @@ -0,0 +1,27 @@
> [...]
> +    {
> +      message = "cannot use libc++ on x86_64-linux";
> +      assertion = backendStdenv.hostNixSystem == "x86_64-linux" -> backendStdenv.cc.libcxx == null;
> +    }
> +  ];
> +
> +  # There's a comment with a reference to /usr
> +  allowFHSReferences = true;

Can it be patched out?
