From: "ConnorBaker" <ConnorBaker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/99] cudaPackages: build redists from manifests and add CUDA 13
Date: Fri, 03 Oct 2025 18:44:41 +0000
Message-ID: <437723.rc2402996256@nixpkgs.nixlore.dev>
In-Reply-To: <437723.patch.8af89d087539@nixpkgs.nixlore.dev>
References: <437723@nixpkgs.nixlore.dev> <437723.patch.8af89d087539@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/437723#discussion_r2402996256
X-GitHub-Login: ConnorBaker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/cuda-modules/packages/nsight_systems.nix b/pkgs/development/cuda-modules/packages/nsight_systems.nix
> @@ -0,0 +1,147 @@
> [...]
> +    xorg.libXtst
> +  ]
> +  # NOTE(@connorbaker): Seems to be required only for aarch64-linux.
> +  ++ lib.optionals backendStdenv.hostPlatform.isAarch64 [
> +    gst_all_1.gst-plugins-bad
> +  ];
> +
> +  postInstall = ''

nixLog
