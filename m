From: "Joibel" <Joibel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] argo-workflows: 3.6.10 -> 4.0.5
Date: Tue, 25 Aug 2026 14:48:33 +0000
Message-ID: <520934.rc3854198411@nixpkgs.nixlore.dev>
In-Reply-To: <520934.rc3853425777@nixpkgs.nixlore.dev>
References: <520934@nixpkgs.nixlore.dev> <520934.rc3853425777@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/520934#discussion_r3854198411
X-GitHub-Login: Joibel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ar/argo-workflows/package.nix b/pkgs/by-name/ar/argo-workflows/package.nix
> @@ -30,14 +30,19 @@ buildGoModule (finalAttrs: {
>      installShellFiles
>    ];
>  
> +  preBuild = ''
> +    mkdir -p ui/dist/app
> +    echo "Built without static files" > ui/dist/app/index.html

The binary being built here is a multi-purpose binary. It acts as the CLI, but can also act as the argo-server component in the kubernetes cluster. In that role it acts as an API server. In that role it can also serve the Web UI frontend - that's these these static files.

The static files are built from source during the build process when building the argo-server docker image.

We don't need them here, this binary can actually act as an API server, but it's not intended to do that and it would increase the size of the result. The build time and build deps would also increase. 

The build requires that index.html file to exist as it's embedded using go's `embed` and this is easiest to make unconditional. This is the same thing that happens upstream when we build the CLI there, we put some dummy content in instead to satisfy go. We separately distribute the CLI from the argo-server, partially as CLI is built for loads more architectures, and partially because the argo-server is shipped as a docker image.
