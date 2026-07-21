From: "sarahec" <sarahec@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vivaldi-ffmpeg-codecs: use stdenvNoCC and fix path for aarch64
Date: Tue, 21 Jul 2026 17:04:21 +0000
Message-ID: <544196.rc3624126201@nixpkgs.nixlore.dev>
In-Reply-To: <544196.patch.9573691ca7c9@nixpkgs.nixlore.dev>
References: <544196@nixpkgs.nixlore.dev> <544196.patch.9573691ca7c9@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/544196#discussion_r3624126201
X-GitHub-Login: sarahec
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/vi/vivaldi-ffmpeg-codecs/package.nix b/pkgs/by-name/vi/vivaldi-ffmpeg-codecs/package.nix
> @@ -2,7 +2,7 @@
>    fetchurl,
>    lib,
>    squashfsTools,
> -  stdenv,

This change isn't needed. `stdenv` doesn't automatically pull the CC toolchain into the closure; it's only pulled in if it's used. I confirmed this with dotlambda last year.
