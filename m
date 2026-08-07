From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/17] nixos/tests: implement X11 for nspawn; nixos/tests/firefox*: migrate to nspawn
Date: Fri, 07 Aug 2026 20:42:33 +0000
Message-ID: <543078.rc3738646220@nixpkgs.nixlore.dev>
In-Reply-To: <543078.rc3738050025@nixpkgs.nixlore.dev>
References: <543078@nixpkgs.nixlore.dev> <543078.rc3738050025@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/543078#discussion_r3738646220
X-GitHub-Login: mweinelt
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

Yeah, debuggability is a concern. I don't think Firefox is a great target to develop these features against.

I thought the next push would be to have graphical tests using Wayland, not in containers.
