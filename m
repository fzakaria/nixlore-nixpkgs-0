From: "coolcuber" <coolcuber@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] macaulay2: various cleanups
Date: Tue, 29 Sep 2026 19:57:02 +0000
Message-ID: <568020.rc4137715784@nixpkgs.nixlore.dev>
In-Reply-To: <568020.rc4137306574@nixpkgs.nixlore.dev>
References: <568020@nixpkgs.nixlore.dev> <568020.rc4137306574@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/568020#discussion_r4137715784
X-GitHub-Login: coolcuber
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ma/macaulay2/package.nix b/pkgs/by-name/ma/macaulay2/package.nix
> @@ -286,6 +285,7 @@ stdenv.mkDerivation (finalAttrs: {
>        decomposition of ideals, integral closure of rings, and more.
>      '';
>      homepage = "https://macaulay2.com/";
> +    changelog = "https://macaulay2.com/doc/Macaulay2/share/doc/Macaulay2/Macaulay2Doc/html/_changes_cm_sp${finalAttrs.version}.html";
>      license = lib.licenses.gpl3Only;

The code for Macaulay2 is licensed under GPLv2+, but the binaries are GPLv3 because they link some LGPLv3 code.  I polled around what we're actually meaning in `meta.license` and most agreed that the more restrictive option is safer.  I actually had this way when I first added it but changed it in #546294.
