From: "haansn08" <haansn08@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos: systemd-localed ignores services.xserver.xkb.layout
Date: Sun, 12 Jul 2026 01:12:13 +0000
Message-ID: <540709.c4949435773@nixpkgs.nixlore.dev>
In-Reply-To: <540709@nixpkgs.nixlore.dev>
References: <540709@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/540709#issuecomment-4949435773
X-GitHub-Login: haansn08
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The root cause seems to be that `graphical-desktop.nix` generates a `/etc/X11/xorg.conf.d/00-keyboard.conf` with empty Option values and `systemd-localed` does not like it.

This file does not work:
```
# /etc/X11/xorg.conf.d/00-keyboard.conf
Section "InputClass"
  Identifier "Keyboard catchall"
  MatchIsKeyboard "on"
  Option "XkbModel" "pc104"
  Option "XkbLayout" "de"
  Option "XkbOptions" "terminate:ctrl_alt_bksp"
  Option "XkbVariant" ""
EndSection
```

This file works:
```
# /etc/X11/xorg.conf.d/00-keyboard.conf
Section "InputClass"
  Identifier "Keyboard catchall"
  MatchIsKeyboard "on"
  Option "XkbModel" "pc104"
  Option "XkbLayout" "de"
  Option "XkbOptions" "terminate:ctrl_alt_bksp"
  #Option "XkbVariant" ""
EndSection
```
