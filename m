From: "nikstur" <nikstur@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] systemd: remove bash
Date: Fri, 01 Aug 2025 09:43:46 +0000
Message-ID: <429972.rc2247479005@nixpkgs.nixlore.dev>
In-Reply-To: <429972.rc2247422689@nixpkgs.nixlore.dev>
References: <429972@nixpkgs.nixlore.dev> <429972.rc2247422689@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/429972#discussion_r2247479005
X-GitHub-Login: nikstur
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/systemd/default.nix b/pkgs/os-specific/linux/systemd/default.nix
> @@ -466,7 +465,6 @@ stdenv.mkDerivation (finalAttrs: {
>      (lib.mesonOption "version-tag" version)
>      (lib.mesonOption "mode" "release")
>      (lib.mesonOption "tty-gid" "3") # tty in NixOS has gid 3
> -    (lib.mesonOption "debug-shell" "${bashInteractive}/bin/bash")

As it currently stands, /bin/sh is required for any system just like /run/current-system. Both need to be setup arbitrarily early (as in before the stage 2 systemd starts) becaues of the `system()` call from libc.

 /bin/sh on NixOS is also a fully fledged bashInteractive with tab completion and all the other bells and whistles. If you have any other shell in your PATH, you can always switch to it from the debug-shell (i.e. /bin/sh).

I think /bin/sh is very sensible. It will always be there on a normal system and if you really want a system completely without a shell, you don't have to recompile systemd to achieve it.

However, I won't die on this hill, if the consensus is that we prefer `/run/current-system/sw/bin/bash`, I'm happy to change it.
