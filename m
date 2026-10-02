From: "novalkun" <novalkun@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] zoom-us: 7.1.5.4332 -> 7.2.1.5760, fix missing libuuid and trim the FHS environment
Date: Fri, 02 Oct 2026 07:32:14 +0000
Message-ID: <568883.rc4163714593@nixpkgs.nixlore.dev>
In-Reply-To: <568883.patch.af42fd2d45ab@nixpkgs.nixlore.dev>
References: <568883@nixpkgs.nixlore.dev> <568883.patch.af42fd2d45ab@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/568883#discussion_r4163714593
X-GitHub-Login: novalkun
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/zo/zoom-us/package.nix b/pkgs/by-name/zo/zoom-us/package.nix
> @@ -183,6 +183,7 @@ let
>        pkgs.qt6.qtdeclarative
>        pkgs.stdenv.cc.cc
>        pkgs.udev
> +      pkgs.util-linux

`util-linux` pulls in a fair amount of unrelated binaries (`fdisk`, `mount`, `login`, ...). Would `util-linuxMinimal` be enough here? It provides the same `libuuid.so.1` (its `lib` output is linked into the FHS env too), so it would keep the closure smaller. Something like `pkgs.util-linuxMinimal   # provides libuuid.so.1`. Happy to leave it as-is if you'd rather stay explicit.
