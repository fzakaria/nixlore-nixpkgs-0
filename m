From: "Kiskae" <Kiskae@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] linuxPackages.nvidiaPackages.legacy_*: update kernel patches
Date: Thu, 10 Sep 2026 05:51:39 +0000
Message-ID: <555840.rc3975965641@nixpkgs.nixlore.dev>
In-Reply-To: <555840.rc3974503231@nixpkgs.nixlore.dev>
References: <555840@nixpkgs.nixlore.dev> <555840.rc3974503231@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/555840#discussion_r3975965641
X-GitHub-Login: Kiskae
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/nvidia-x11/legacy340-for-nix-kernel-modules.patch b/pkgs/os-specific/linux/nvidia-x11/legacy340-for-nix-kernel-modules.patch
> @@ -0,0 +1,36 @@
> [...]
> ++++ b/kernel/Makefile
> +@@ -182,6 +182,10 @@ ccflags-y += -UDEBUG -U_DEBUG -DNDEBUG
> + #
> + 
> + src ?= .
> ++ifneq (,$(findstring /nix/store,$(src)))
> ++ src := $(shell pwd)
> ++endif

This old driver has a very old KBuild which picks up the 'src' environment variable from nix and then tried to create files in the read-only modsrc output.

The patch ensures that it uses the current directory instead.
