From: "nezia1" <nezia1@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] formats.kdl: init (usage ergonomics)
Date: Wed, 23 Jul 2025 16:21:25 +0000
Message-ID: <426828.c3109317430@nixpkgs.nixlore.dev>
In-Reply-To: <426828@nixpkgs.nixlore.dev>
References: <426828@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/426828#issuecomment-3109317430
X-GitHub-Login: nezia1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Potential issue with trying to use the `pkgs.writers` namespace: [It seems to expect that data formats come from `pkgs.formats`](https://github.com/hsjobeki/nixpkgs/blob/f0efec9cacfa9aef98a3c70fda2753b9825e262f/pkgs/build-support/writers/data.nix#L67-L98).
> 
> But, like, [`writeNginxConfig`](https://github.com/NixOS/nixpkgs/blob/ebb563419858c09822118de8c942a0e3b2bd354e/pkgs/build-support/writers/scripts.nix#L1099-L1111) is not from `pkgs.formats`. It has no `formats` counterpart. It's also just weirdly in the `scripts.nix` file, even though it's obviously not a script. lol. Literally every other format here has a `*Bin` counterpart, because they define executables, but `writeNginxConfig` doesn't, because it's a _config_.
> 
> Following the precedent of `pkgs.writers.writeNginxConfig`, it seems obvious that `pkgs.writers.writeKDL` doesn't have to come from `pkgs.formats`.
> 
> But was `writeNginxConfig` maybe a mistake? Like, idk lol. Should we be saying "oh lol there's precedent" or should we think harder about this?

[`pkgs.writers` is for inline programming languages](https://wiki.nixos.org/wiki/Nix-writers), they do not have to be under `pkgs.formats`. `writeNginxConfig` is kind of a weird exception, and should probably not be in there.

EDIT: Are we going to actually want a `toKDL` function? I'm wondering if we would want `pkgs.{from,to}KDL` or `pkgs.kdl.{from,to}KDL`. First one does *feel* better in my opinion, but we might want other functions than from and to.
