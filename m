From: "mio-aotearoa" <mio-aotearoa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: bombsquad: no icon
Date: Mon, 16 Feb 2026 03:34:44 +0000
Message-ID: <488709.c3906260644@nixpkgs.nixlore.dev>
In-Reply-To: <488709@nixpkgs.nixlore.dev>
References: <488709@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/488709#issuecomment-3906260644
X-GitHub-Login: mio-aotearoa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

workaround: 
```
mkdir -p ~/.local/share/icons/hicolor/256x256/apps
cp /run/current-system/sw/share/icons/hicolor/1024x1024/apps/bombsquad.png \
   ~/.local/share/icons/hicolor/256x256/apps/bombsquad.png
```

with home-manager:
```
  home.activation.iconWorkaround = lib.hm.dag.entryAfter [ "writeBoundary" ] ''
    if [ -f /run/current-system/sw/share/icons/hicolor/1024x1024/apps/bombsquad.png ]; then
      mkdir -p ~/.local/share/icons/hicolor/256x256/apps
      rm -f ~/.local/share/icons/hicolor/256x256/apps/bombsquad.png
      cp /run/current-system/sw/share/icons/hicolor/1024x1024/apps/bombsquad.png ~/.local/share/icons/hicolor/256x256/apps/bombsquad.png
    fi
  '';
```
