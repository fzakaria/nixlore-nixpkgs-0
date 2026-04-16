From: "SomeoneSerge" <SomeoneSerge@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.pytorch3d: cleanup, fix build with cudaSupport
Date: Thu, 16 Apr 2026 13:47:53 +0000
Message-ID: <510334.rc3093655474@nixpkgs.nixlore.dev>
In-Reply-To: <510334.patch.8cee6dfd2254@nixpkgs.nixlore.dev>
References: <510334@nixpkgs.nixlore.dev> <510334.patch.8cee6dfd2254@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/510334#discussion_r3093655474
X-GitHub-Login: SomeoneSerge
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/pytorch3d/default.nix b/pkgs/development/python-modules/pytorch3d/default.nix
> @@ -2,39 +2,51 @@
> [...]
> +    tag = "v${finalAttrs.version}";
>      hash = "sha256-k+hqAy0T5ZReJ8jWuKJ/VTzjqd4qo8rrcFo8y4LJhhY=";
>    };
>  
> -  nativeBuildInputs = lib.optionals cudaSupport [ cudaPackages.cuda_nvcc ];
> +  nativeBuildInputs = lib.optionals cudaSupport [
> +    cudaPackages.cuda_nvcc
> +  ];

jfc did nixfmt change behaviour again
