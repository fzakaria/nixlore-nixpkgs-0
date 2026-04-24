From: "magicquark" <magicquark@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] ibm-plex: 1.1.0 -> 0-unstable-2026-02-12, refactor, add maintainer magicquark
Date: Fri, 24 Apr 2026 20:22:07 +0000
Message-ID: <505549.c4316081004@nixpkgs.nixlore.dev>
In-Reply-To: <505549@nixpkgs.nixlore.dev>
References: <505549@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/505549#issuecomment-4316081004
X-GitHub-Login: magicquark
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > While there is scope to also install the WebFonts that ibm-plex package, I have not pursued it as part of this PR.
> 
> 
> 
> It is a simple matter of
> 
> ```
> 
> outputs = [ "out" "webfont" ];
> 
> ```
> 
> 
> 
> As of https://github.com/NixOS/nixpkgs/pull/512780 we do export the webfont, so not continuing to do so would be a regression. :)

It is not that simple. In the linked PR, the hinted, unhinted and split fonts have been removed in their entirety. 

By doing this, for font families like "sans-jp" or "sans-kr", the PR removes all of the "woff" and "woff2" fonts. But it still declares, universally, that an output `webfont` exists.

When a user uses the `familes` option with "sans-kr" , the derivation fails to build as the output for `webfont` does not exist. This is a breaking change as the interface for selectively installing fonts no longer works.

Incidentally, the PR also breaks the "sans-jp" font in its entirety as all variants of that font are hinted/unhinted and split/unsplit, so it is no longer present in the output.

Here is an example that you can run in the repl.

```nix
nix repl

:lf github:/nixos/nixpkgs

pkgs = legacyPackages.aarch64-linux

:b (pkgs.ibm-plex.override { families = ["sans"];})

This derivation produced the following outputs:
  out -> /nix/store/27s1gfj06nr26hy4ljfxlzjcr16azzzm-ibm-plex-1.1.0
  webfont -> /nix/store/pc0giana3h4iarxmlc5c7vszj6y39pqy-ibm-plex-1.1.0-webfont

:b (pkgs.ibm-plex.override { families = ["sans-jp"];})      

error: builder for '/nix/store/ijapc5wzfkz1vr7f2mzhayis9nncxmkf-ibm-plex-1.1.0.drv' failed to produce output path for output 'out' at '/nix/store/ijapc5wzfkz1vr7f2mzhayis9nncxmkf-ibm-plex-1.1.0.drv.chroot/root/nix/store/km5bkd8dxsg2zk0603i15k12y06s4d4z-ibm-plex-1.1.0'

:b (pkgs.ibm-plex.override { families = ["sans-kr"];})

error: builder for '/nix/store/ypg28crbzvzflig0v9qidqwmdgrv43zw-ibm-plex-1.1.0.drv' failed to produce output path for output 'webfont' at '/nix/store/ypg28crbzvzflig0v9qidqwmdgrv43zw-ibm-plex-1.1.0.drv.chroot/root/nix/store/lap647s9zk6kszks1wlkympcdkc9bm8r-ibm-plex-1.1.0-webfont'
```
