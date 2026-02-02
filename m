From: "GamerBene19" <GamerBene19@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_nixos/console:_Unable_to_type_=E2=82=AC_in_TTY?=
Date: Mon, 02 Feb 2026 11:31:36 +0000
Message-ID: <484191.c3834579356@nixpkgs.nixlore.dev>
In-Reply-To: <484191@nixpkgs.nixlore.dev>
References: <484191@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/484191#issuecomment-3834579356
X-GitHub-Login: GamerBene19
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> could you share your configuration with me

This is what I currently use
```
  services.xserver.xkb.layout = "de";
  services.xserver.xkb.model = "pc105";
  console.useXkbConfig = true;
  # console.keyMap = "de-latin1";
  console.font = "Lat2-Terminus16";
```
But it has worked without the `pc105` option aswell -- I just added it for completeness sake.

This config results in
```
[~] <> * cat /etc/vconsole.conf
KEYMAP=/nix/store/8n0idgjbxml9q53hrrx0zhyn5lyqs8xv-xkb-console-keymap
FONT=Lat2-Terminus16
```
Which makes it so that in TTY I get `€` (instead of `¤`) when I press AltGr + e. The terminal font is not correctly applied during boot, but that is [another (fixed) issue](https://github.com/NixOS/nixpkgs/issues/219239).

>  The only difference I have with you is my layout. Maybe something broken with fr layout.

Might be. From a quick glance it looks like AltGr + e also is € on a French layout. I guess you could try temporarily switching to "de" to see if it works then. If it does, it could be that the French xkb layout that is broken, but I'm not sure.

You might also try restarting `systemd-vconsole-setup.service` after boot and you might want have a look into the (fixed) issue I linked above. Perhaps that helps.
