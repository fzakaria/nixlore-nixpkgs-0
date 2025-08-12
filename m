From: "gepbird" <gepbird@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] flameshot: 12.1.0-unstable-2025-05-04 -> 13.0.1
Date: Tue, 12 Aug 2025 18:57:10 +0000
Message-ID: <431307.c3180598494@nixpkgs.nixlore.dev>
In-Reply-To: <431307@nixpkgs.nixlore.dev>
References: <431307@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/431307#issuecomment-3180598494
X-GitHub-Login: gepbird
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Finally, regarding the missing icons on Darwin. @gepbird
That, I have no clue currently; What is suspicious is that I don't see qtsvg among other libraries in the framework despite it being included. I have tried to pass it via propagatedBuildInputs, but to no avail. I'll take the next few days to look through build of Flameshot again to see if I missed some macOS quirks, then update all commits also based on the reviews.

Thanks for looking into it, some info about my environment:
I encountered it on x86_64-linux, not Darwin. To test this PR, first I stopped the systemd user unit that is defined by the flameshot module in home-manager. Then I built the package on this PR, ran the binary and got noticed there are no icons, and made sure on HEAD~4 this worked. I'm using X11, dwm.

~~Now I found out deleting my home-manager generated configuration fixes the icons, most likely that module just needs to be updated.~~ I tried it again, and I still don't have icons, I'm not sure how I got there for the first time. I also get this output:

```console
QPainter::begin: Paint device returned engine == 0, type: 2
QPainter::setRenderHint: Painter must be active to set rendering hints
QPainter::setCompositionMode: Painter not active
QPainter::translate: Painter not active
QPainter::setPen: Painter not active
QPainter::setBrush: Painter not active
QPainter::drawEllipse: Painter not active
QPainter::setBrush: Painter not active
QPainter::drawEllipse: Painter not active
```

~~I'll check the flameshot changes and bisect my config~~ I didn't find anything related in the changelog
