From: "booxter" <booxter@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/17] nixos/tests: implement X11 for nspawn; nixos/tests/firefox*: migrate to nspawn
Date: Sat, 15 Aug 2026 02:12:16 +0000
Message-ID: <543078.rc3788223412@nixpkgs.nixlore.dev>
In-Reply-To: <543078.rc3738050025@nixpkgs.nixlore.dev>
References: <543078@nixpkgs.nixlore.dev> <543078.rc3738050025@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/543078#discussion_r3788223412
X-GitHub-Login: booxter
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/tests/common/x11.nix b/nixos/tests/common/x11.nix
> @@ -1,19 +1,44 @@
> -{ lib, ... }:
> +{ config, lib, ... }:
>  
> +let
> +  isHeadless = config.boot.isNspawnContainer;

There are two considerations here:

1. **Is it generally possible to throw a leg into nspawn container to see its headless X11?** I think the answer is yes (though I haven't tried it, yet): one would start a VNC server like x11vnc inside the container, attach it to DISPLAY :0, then connect a VNC client to the server port (in the namespace). That should work. (With Wayland, the approach would be similar.)

2. **Is it possible to do so on all platforms that currently work with interactive driver?** I'm afraid the answer may actually be no - without major rework: by definition, you can't run nspawn locally on top of MacOS kernel (at least not without some virtualization mechanism).

There _may_ still be some venues to explore for MacOS. For example, [this project](https://github.com/J-x-Z/cocoa-way#apple-container-transport) supports running GUI Wayland apps inside Apple containers, piping Wayland stream via a Unix socket to the hypervisor (MacOS) running their Wayland compositor. (Something of similar shape could also be implemented for X11.)
