From: "cromachina" <cromachina@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: python pysdl3: import attempts to write to nix store and the import is very slow
Date: Wed, 03 Jun 2026 16:09:11 +0000
Message-ID: <527580.c4614411081@nixpkgs.nixlore.dev>
In-Reply-To: <527580@nixpkgs.nixlore.dev>
References: <527580@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/527580#issuecomment-4614411081
X-GitHub-Login: cromachina
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

When I inspect the nix store location, the `__doc__.py` file is indeed already there.
It's possible that `__init__.py` is somehow not locating `__doc_file__` even though it's there, however the `__doc_generator__` flag should have already short circuited that. Environment issue, maybe?

Attempting to set the environment variable in code silences the write error, however it breaks the import in other ways (the import is still very slow for some reason):
```py
import os
os.environ['SDL_DOC_GENERATOR'] = '0'
import sdl3
```
The import appears to be incomplete and symbols that were there are now are missing:
```
    def render_texture(self, texture:sdl3.LP_SDL_Texture, srcrect=None, dstrect=None):
                                     ^^^^^^^^^^^^^^^^^^^
AttributeError: module 'sdl3' has no attribute 'LP_SDL_Texture'
```
