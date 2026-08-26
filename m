From: "adamcstephens" <adamcstephens@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] OVMF: fix build for -none-elf targets
Date: Wed, 26 Aug 2026 02:25:44 +0000
Message-ID: <556454.rc3859156371@nixpkgs.nixlore.dev>
In-Reply-To: <556454.patch.ff13100ada93@nixpkgs.nixlore.dev>
References: <556454@nixpkgs.nixlore.dev> <556454.patch.ff13100ada93@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/556454#discussion_r3859156371
X-GitHub-Login: adamcstephens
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

```suggestion
  ++ lib.optionals (stdenv.hostPlatform.isAarch64 || stdenv.hostPlatform.isNone) [ "relro" ];
```

aarch64-linux is not kernel.none. Switching to `optionals` is my suggestion since you're touching this line.
