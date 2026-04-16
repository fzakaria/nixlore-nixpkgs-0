From: "kalekseev" <kalekseev@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] playwright: fix webkit on linux
Date: Thu, 16 Apr 2026 04:05:48 +0000
Message-ID: <510475.rc3090721728@nixpkgs.nixlore.dev>
In-Reply-To: <510475.patch.7f6a6fb1c76e@nixpkgs.nixlore.dev>
References: <510475@nixpkgs.nixlore.dev> <510475.patch.7f6a6fb1c76e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/510475#discussion_r3090721728
X-GitHub-Login: kalekseev
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/web/playwright/webkit.nix b/pkgs/development/web/playwright/webkit.nix
> @@ -182,10 +183,10 @@ let
> [...]
>        rm -rf $out/minibrowser-wpe/sys
>  
> -      # TODO: still fails on ubuntu trying to find libEGL_mesa.so.0
>        wrapProgram $out/minibrowser-wpe/bin/MiniBrowser \
>          --prefix GIO_EXTRA_MODULES ":" "${glib-networking}/lib/gio/modules/" \
> -        --prefix LD_LIBRARY_PATH ":" $out/minibrowser-wpe/lib
> +        --prefix LD_LIBRARY_PATH ":" $out/minibrowser-wpe/lib \
> +        --run "source ${mesa.llvmpipeHook}/nix-support/setup-hook"

No idea if it's okay to use that hook here. 
What actually fixes the problem is this env var `export __EGL_VENDOR_LIBRARY_FILENAMES=@mesa@/share/glvnd/egl_vendor.d/50_mesa.json`
