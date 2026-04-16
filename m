From: "phaer" <phaer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] playwright: fix webkit on linux
Date: Thu, 16 Apr 2026 09:20:49 +0000
Message-ID: <510475.rc3092109748@nixpkgs.nixlore.dev>
In-Reply-To: <510475.rc3090721728@nixpkgs.nixlore.dev>
References: <510475@nixpkgs.nixlore.dev> <510475.rc3090721728@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/510475#discussion_r3092109748
X-GitHub-Login: phaer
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

> Still not sure if we should set it by default because it's unclear how it will affect machines with nvidia gpu driver.

I have not tested yet, but I do believe that could be problematic with proprietary nvidia drivers indeed as they are using there own `libEGL`.

Might be sufficient to prepend mesas libs to LD_LIBRARY_PATH, but it's all a bit hacky IMO.

So forcing software rendering might actually be the safer idea here? Either via the hook, or just via `LIBGL_ALWAYS_SOFTWARE=1`.  In any case that should be somewhat portable and with the primary use of this being CI tests, I think being able to run it in gpu-less environments is more important then hardware acceleration. At least for a start.
