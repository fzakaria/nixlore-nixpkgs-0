From: "nikstur" <nikstur@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nixos: use a merged /usr layout
Date: Mon, 16 Nov 2026 10:25:44 +0000
Message-ID: <582670.rc4584543578@nixpkgs.nixlore.dev>
In-Reply-To: <582670.r5918428018@nixpkgs.nixlore.dev>
References: <582670@nixpkgs.nixlore.dev> <582670.r5918428018@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/582670#discussion_r4584543578
X-GitHub-Login: nikstur
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/systemd/default.nix b/pkgs/os-specific/linux/systemd/default.nix
> @@ -247,7 +247,6 @@ stdenv.mkDerivation (finalAttrs: {
>      ./0002-Change-usr-share-zoneinfo-to-etc-zoneinfo.patch
>      ./0003-add-rootprefix-to-lookup-dir-paths.patch
>      ./0004-path-util.h-add-placeholder-for-DEFAULT_PATH_NORMAL.patch
> -    ./0005-core-don-t-taint-on-unmerged-usr.patch

From my previous experiences I would decouple this from the actual changes to systemd. Otherwise if something goes wrong in staging we have to do this ugly hack of overriding systemd.package again. 

But your call. If you want to send this to staging, I'm fine with it.
