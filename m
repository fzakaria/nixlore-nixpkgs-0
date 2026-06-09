From: "alfarelcynthesis" <alfarelcynthesis@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: python pysdl3: import attempts to write to nix store and the import is very slow
Date: Tue, 09 Jun 2026 17:10:49 +0000
Message-ID: <527580.c4662146129@nixpkgs.nixlore.dev>
In-Reply-To: <527580@nixpkgs.nixlore.dev>
References: <527580@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/527580#issuecomment-4662146129
X-GitHub-Login: alfarelcynthesis
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Wouldn't that cause a build failure? However, when inspecting doc info with an LSP like in vscode, the doc information does seem to be there, I think:
> https://private-user-images.githubusercontent.com/82557197/602321825-894342aa-5a7d-4fcd-bd18-a915b1086285.png?jwt=eyJ0eXAiOiJKV1QiLCJhbGciOiJIUzI1NiJ9.eyJpc3MiOiJnaXRodWIuY29tIiwiYXVkIjoicmF3LmdpdGh1YnVzZXJjb250ZW50LmNvbSIsImtleSI6ImtleTUiLCJleHAiOjE3ODEwMjQ4OTAsIm5iZiI6MTc4MTAyNDU5MCwicGF0aCI6Ii84MjU1NzE5Ny82MDIzMjE4MjUtODk0MzQyYWEtNWE3ZC00ZmNkLWJkMTgtYTkxNWIxMDg2Mjg1LnBuZz9YLUFtei1BbGdvcml0aG09QVdTNC1ITUFDLVNIQTI1NiZYLUFtei1DcmVkZW50aWFsPUFLSUFWQ09EWUxTQTUzUFFLNFpBJTJGMjAyNjA2MDklMkZ1cy1lYXN0LTElMkZzMyUyRmF3czRfcmVxdWVzdCZYLUFtei1EYXRlPTIwMjYwNjA5VDE3MDMxMFomWC1BbXotRXhwaXJlcz0zMDAmWC1BbXotU2lnbmF0dXJlPTk4MjVlNmJkZjg3NDQzNDNjYTBkYTgxOGViMjZiMmU0N2IyOTdhYmEwNmE4NTdkNjVhNDM1MzFiZGVhOTFiYTMmWC1BbXotU2lnbmVkSGVhZGVycz1ob3N0JnJlc3BvbnNlLWNvbnRlbnQtdHlwZT1pbWFnZSUyRnBuZyJ9.yKG1MuzeNoISmIzuvxQc6WbJ-DzmHHRtsElW1ro0gK0

It wouldn't cause a build failure, it would just leave the old out-of-date docs in the build, unfortunately, which will still be mostly correct when an LS is looking at them.
Honestly not sure if the version mismatch would cause pysdl3 to try and download the newer up-to-date version, but that's one possible explanation.

> When I inspect the nix store location, the `__doc__.py` file is indeed already there. It's possible that `__init__.py` is somehow not locating `__doc_file__` even though it's there, however the `__doc_generator__` flag should have already short circuited that. Environment issue, maybe?
>
> Attempting to set the environment variable in code silences the write error, however it breaks the import in other ways (the import is still very slow for some reason):
>
> import os
> os.environ['SDL_DOC_GENERATOR'] = '0'
> import sdl3
>
> The import appears to be incomplete and symbols that were there are now are missing:
>
> ```
>     def render_texture(self, texture:sdl3.LP_SDL_Texture, srcrect=None, dstrect=None):
>                                      ^^^^^^^^^^^^^^^^^^^
> AttributeError: module 'sdl3' has no attribute 'LP_SDL_Texture'
> ```
I would assume that this error is because the `doc.py` version is mismatched with the pysdl3 version, and the signature has changed in some way.
It's skipping the slow failing download of the new docs, but the stale docs are still wrong.

If I'm wrong about this and having the correct doc version in the build still has import delays then this'll need more investigation, but hopefully #516273 will fix this once I get around to writing the custom updater as sandro suggested.
