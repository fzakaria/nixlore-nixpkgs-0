From: "LAK132" <LAK132@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: renderdoc: Unable to launch certain SDL2 applications
Date: Thu, 23 Jul 2026 16:15:38 +0000
Message-ID: <507785.c5060740353@nixpkgs.nixlore.dev>
In-Reply-To: <507785@nixpkgs.nixlore.dev>
References: <507785@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/507785#issuecomment-5060740353
X-GitHub-Login: LAK132
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

from https://discourse.nixos.org/t/cannot-get-renderdoc-running-because-it-cannot-load-sdl3/71437/4:

> `sdl2-compat` relies on the rpath of its shared object which seems to not be respected by renderdoc. You can set the `LD_LIBRARY_PATH` to the nix path of sdl3 lib before running renderdoc as a workaround, e.g.:
>
> ```
>export LD_LIBRARY_PATH=/nix/store/51nk3fvb6hfgnx3x595kpjw59rmqv8hy-sdl3-3.2.24-lib/lib/
>```
and https://discourse.nixos.org/t/cannot-get-renderdoc-running-because-it-cannot-load-sdl3/71437/8:

> Ideally `sdl2-compat` would just link the `sdl3` dynamically instead of dlopening it at runtime. I’ve searched through its options but this doesn’t seem to be supported at the moment. The main sdl lib has such option (`SDL_DEPS_SHARED=OFF`) so it’s not out of the question for them to add it to the compatibility layer as well,
>
>The other option would be to fix renderdoc to respect the rpath. I don’t have any experience with renderdoc so I don’t know if it’s a hard problem.

this seems to be a double whammy of sdl2-compat being weird and renderdoc not knowing how to handle it.
the `export LD_LIBRARY_PATH=<path to sdl3>` trick worked for me to get my program launching, though i'm now running into an issue where renderdoc is seeing `eglSwapBuffers` and absolutely nothing else, no idea if that's related.
