From: "qbisi" <qbisi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nixos/grub: add support for loading deviceTree
Date: Sun, 12 Oct 2025 21:30:27 +0000
Message-ID: <446563.c3395380785@nixpkgs.nixlore.dev>
In-Reply-To: <446563@nixpkgs.nixlore.dev>
References: <446563@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/446563#issuecomment-3395380785
X-GitHub-Login: qbisi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> It seems that adding a `boot.loader.loadDeviceTree` option would make the `extlinux` module inconsistent in the sense that it would not be respecting this option, since it doesn't even use it. Though given that the `extlinux` module is inconsistent in other ways (e.g. it doesn't install specialisations), I don't think there's much we should do about that here.

https://github.com/NixOS/nixpkgs/blob/0b4defa2584313f3b781240b29d61f6f9f7e0df3/nixos/modules/system/boot/loader/generic-extlinux-compatible/default.nix#L107-L111

by replacing (dtCfg.name != null) with config.boot.loader.loadDeviceTree we can make it somehow consistent.
However extlinux module made the assumption that every generation use the same deviceTree.name as the current active profile, then it load the fdtfile from per generations' $path/dtb directory. That's why it does not make use of bootspec file.
