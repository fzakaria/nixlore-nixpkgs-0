From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] thunderbird-unwrapped: 141.0 -> 142.0
Date: Sat, 23 Aug 2025 06:34:15 +0000
Message-ID: <435439.rc2295299515@nixpkgs.nixlore.dev>
In-Reply-To: <435439.patch.c4a261a0519d@nixpkgs.nixlore.dev>
References: <435439@nixpkgs.nixlore.dev> <435439.patch.c4a261a0519d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/435439#discussion_r2295299515
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/build-mozilla-mach/default.nix b/pkgs/build-support/build-mozilla-mach/default.nix
> @@ -577,7 +577,7 @@ buildStdenv.mkDerivation {
>        xorg.xorgproto
>        zlib
>        (
> -        if (lib.versionAtLeast version "129") then nss_latest else nss_esr # 3.90
> +        if (lib.versionAtLeast version "141") then nss_latest else nss_esr # 3.90

This broke `firefox-esr` (140.x) with
```
ERROR: Requested 'nss >= 3.112' but version of NSS is 3.101.1
```
