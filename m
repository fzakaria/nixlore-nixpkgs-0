From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] paperless-ngx: 2.19.6 -> 2.20.0
Date: Sun, 07 Dec 2025 00:35:41 +0000
Message-ID: <464405.rc2595706668@nixpkgs.nixlore.dev>
In-Reply-To: <464405.patch.5dbfc1d404b5@nixpkgs.nixlore.dev>
References: <464405@nixpkgs.nixlore.dev> <464405.patch.5dbfc1d404b5@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/464405#discussion_r2595706668
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/pa/paperless-ngx/package.nix b/pkgs/by-name/pa/paperless-ngx/package.nix
> @@ -168,11 +168,10 @@ python.pkgs.buildPythonApplication rec {
> [...]
> -    "django-cors-headers"
> -    "drf-spectacular-sidecar"
> -    "filelock"
> -    "ocrmypdf"
> +    "python-dotenv"
>      "redis"
> +    # requested by maintainer
> +    "ocrmypdf"

This is simply not enough. Today alone I had to unpin two other packages. I will make a PR to set `pythonRelaxDeps = true` and if that's not merged or reverted I will merge PRs regardless of whether they break paperless-ngx.
