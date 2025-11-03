From: "Atemu" <Atemu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gl-gsync-demo: move to by-name, modernize
Date: Mon, 03 Nov 2025 18:33:50 +0000
Message-ID: <450992.rc2487480644@nixpkgs.nixlore.dev>
In-Reply-To: <450992.patch.6d015ef7f230@nixpkgs.nixlore.dev>
References: <450992@nixpkgs.nixlore.dev> <450992.patch.6d015ef7f230@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/450992#discussion_r2487480644
X-GitHub-Login: Atemu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/gl/gl-gsync-demo/package.nix b/pkgs/by-name/gl/gl-gsync-demo/package.nix
> @@ -4,11 +4,15 @@
> [...]
> -  libXNVCtrl,
>    libXext,
> +  linuxPackages,
>    lib,
>  }:
>  
> +let
> +  libXNVCtrl = linuxPackages.nvidia_x11.settings.libXNVCtrl;

Nit: 

```suggestion
  inherit (linuxPackages.nvidia_x11.settings) libXNVCtrl;
```
