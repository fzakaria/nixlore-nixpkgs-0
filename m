From: "lzcunt" <lzcunt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] OVMF: fix build for -none-elf targets
Date: Thu, 10 Sep 2026 09:26:08 +0000
Message-ID: <556454.rc3977570925@nixpkgs.nixlore.dev>
In-Reply-To: <556454.rc3859156371@nixpkgs.nixlore.dev>
References: <556454@nixpkgs.nixlore.dev> <556454.rc3859156371@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/556454#discussion_r3977570925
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

Sorry for the late reply, yes aarch64-linux doesn't need relro to be disabled.
