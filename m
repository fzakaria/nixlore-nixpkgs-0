From: "lzcunt" <lzcunt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] OVMF: fix build for -none-elf targets
Date: Wed, 26 Aug 2026 09:48:54 +0000
Message-ID: <556454.rc3861538878@nixpkgs.nixlore.dev>
In-Reply-To: <556454.rc3859156371@nixpkgs.nixlore.dev>
References: <556454@nixpkgs.nixlore.dev> <556454.rc3859156371@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/556454#discussion_r3861538878
X-GitHub-Login: lzcunt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/virtualization/OVMF/default.nix b/pkgs/applications/virtualization/OVMF/default.nix
> @@ -213,7 +213,7 @@ edk2.mkDerivation projectDscPath (finalAttrs: {
>      "pic"
>      "fortify"
>    ]
> -  ++ lib.optional stdenv.hostPlatform.isAarch64 "relro";
> +  ++ lib.optional stdenv.hostPlatform.isNone "relro";

I tested building it and aarch64-linux doesn't seem to need it anymore. I'll build again today just to make sure.
