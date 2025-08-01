From: "arianvp" <arianvp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] systemd: remove bash
Date: Fri, 01 Aug 2025 09:18:12 +0000
Message-ID: <429972.rc2247422689@nixpkgs.nixlore.dev>
In-Reply-To: <429972.patch.294b2f54afb4@nixpkgs.nixlore.dev>
References: <429972@nixpkgs.nixlore.dev> <429972.patch.294b2f54afb4@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/429972#discussion_r2247422689
X-GitHub-Login: arianvp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/systemd/default.nix b/pkgs/os-specific/linux/systemd/default.nix
> @@ -466,7 +465,6 @@ stdenv.mkDerivation (finalAttrs: {
>      (lib.mesonOption "version-tag" version)
>      (lib.mesonOption "mode" "release")
>      (lib.mesonOption "tty-gid" "3") # tty in NixOS has gid 3
> -    (lib.mesonOption "debug-shell" "${bashInteractive}/bin/bash")

This is the only thing I'm a bit worried about.   Could we have this be `/run/current-system/sw/bin/bash` instead?  People might be relying on this? Not sure. Maybe I'm wrong
