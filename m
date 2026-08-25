From: "l0b0" <l0b0@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] argo-workflows: 3.6.10 -> 4.0.5
Date: Tue, 25 Aug 2026 13:25:49 +0000
Message-ID: <520934.rc3853425777@nixpkgs.nixlore.dev>
In-Reply-To: <520934.patch.fd74430770c9@nixpkgs.nixlore.dev>
References: <520934@nixpkgs.nixlore.dev> <520934.patch.fd74430770c9@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/520934#discussion_r3853425777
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

I don't understand why this is here (and why the HTML file is filled with plain text) - maybe a comment would be appropriate? Then maintainers can remove what looks like a workaround once it's no longer relevant.
