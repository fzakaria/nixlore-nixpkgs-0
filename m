From: "jfly" <jfly@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/17] nixos/tests: implement X11 for nspawn; nixos/tests/firefox*: migrate to nspawn
Date: Sat, 15 Aug 2026 03:07:02 +0000
Message-ID: <543078.rc3788336592@nixpkgs.nixlore.dev>
In-Reply-To: <543078.rc3738050025@nixpkgs.nixlore.dev>
References: <543078@nixpkgs.nixlore.dev> <543078.rc3738050025@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/543078#discussion_r3788336592
X-GitHub-Login: jfly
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

> one would start a VNC server like x11vnc inside the container, attach it to DISPLAY :0, then connect a VNC client to the server port (in the namespace)

That would be really cool to see! Are you up for exploring that?

> Is it possible to do so on all platforms that currently work with interactive driver?

Given that a macOS machine would need to be doing some virtualization to *run* nspawn tests, I think it's completely fine if they'd need some virtualization to *debug* them as well. Could we do an interactive-only qemu node that runs a VNC client? (As a non-macos user, I don't personally feel that building this has to block this PR, just knowing there's a way to do it feels sufficient to me.)
