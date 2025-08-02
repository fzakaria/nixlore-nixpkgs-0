From: "trofi" <trofi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] linuxHeaders: fix build on 32-bit systems with 64-bit inodes
Date: Sat, 02 Aug 2025 15:32:22 +0000
Message-ID: <430291.rc2249286001@nixpkgs.nixlore.dev>
In-Reply-To: <430291.rc2249162489@nixpkgs.nixlore.dev>
References: <430291@nixpkgs.nixlore.dev> <430291.rc2249162489@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/430291#discussion_r2249286001
X-GitHub-Login: trofi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/kernel-headers/default.nix b/pkgs/os-specific/linux/kernel-headers/default.nix
> @@ -90,12 +92,24 @@ let
>          # `$(..)` expanded by make alone
>          "HOSTCC:=$(CC_FOR_BUILD)"
>          "HOSTCXX:=$(CXX_FOR_BUILD)"
> +      ]
> +      ++ lib.optionals (stdenvNoCC.buildPlatform.is32bit || true) [

Gah, good catch! I made it unconditional.
