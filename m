From: "NickCao" <NickCao@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] linuxPackages.nvidiaPackages.legacy_*: update kernel patches
Date: Thu, 10 Sep 2026 00:56:05 +0000
Message-ID: <555840.rc3974503231@nixpkgs.nixlore.dev>
In-Reply-To: <555840.patch.abfb17e4c8f3@nixpkgs.nixlore.dev>
References: <555840@nixpkgs.nixlore.dev> <555840.patch.abfb17e4c8f3@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/555840#discussion_r3974503231
X-GitHub-Login: NickCao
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

What's this for?
