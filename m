From: "l0b0" <l0b0@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] argo-workflows: 3.6.10 -> 4.0.5
Date: Tue, 25 Aug 2026 16:33:03 +0000
Message-ID: <520934.rc3855109330@nixpkgs.nixlore.dev>
In-Reply-To: <520934.rc3853425777@nixpkgs.nixlore.dev>
References: <520934@nixpkgs.nixlore.dev> <520934.rc3853425777@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/520934#discussion_r3855109330
X-GitHub-Login: l0b0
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

Sounds good. ~~Would it be OK to just `touch` the file rather than adding some content?~~
