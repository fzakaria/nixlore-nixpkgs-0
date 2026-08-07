From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/17] nixos/tests: implement X11 for nspawn; nixos/tests/firefox*: migrate to nspawn
Date: Fri, 07 Aug 2026 18:48:19 +0000
Message-ID: <543078.rc3738050025@nixpkgs.nixlore.dev>
In-Reply-To: <543078.patch.bf01e5132c7f@nixpkgs.nixlore.dev>
References: <543078@nixpkgs.nixlore.dev> <543078.patch.bf01e5132c7f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/543078#discussion_r3738050025
X-GitHub-Login: Ma27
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

How do you debug this test when something breaks? The nice thing about driverInteractive is that you can actually click around if needed.

cc @mweinelt as proponent of nspawn tests and firefox maintainer, wdyt of this?
