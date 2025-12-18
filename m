From: "emilylange" <emilylange@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] forgejo-runner: 11.3.1 -> 12.2.0
Date: Thu, 18 Dec 2025 23:09:25 +0000
Message-ID: <468244.rc2632940814@nixpkgs.nixlore.dev>
In-Reply-To: <468244.patch.9cb0ab61f4a9@nixpkgs.nixlore.dev>
References: <468244@nixpkgs.nixlore.dev> <468244.patch.9cb0ab61f4a9@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/468244#discussion_r2632940814
X-GitHub-Login: emilylange
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/fo/forgejo-runner/package.nix b/pkgs/by-name/fo/forgejo-runner/package.nix
> @@ -64,21 +68,27 @@ buildGoModule rec {
> [...]
>  
>    postInstall = ''
> -    # fix up go-specific executable naming derived from package name, upstream
> +    # Fix up go-specific executable naming derived from package name, upstream
>      # also calls it `forgejo-runner`
>      mv $out/bin/runner $out/bin/forgejo-runner
> +
> +    # provide backward compatbility since v12 removed bundled git

Nit: There has never been a bundled git. It's always been `go-git`. What's new is that in addition to `go-git`, `git` is now required for certain codepaths.
