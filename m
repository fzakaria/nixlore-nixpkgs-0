From: "GraysonTinker" <GraysonTinker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] 4th: fix build for structuredAttrs
Date: Wed, 16 Sep 2026 20:09:46 +0000
Message-ID: <529404.rc4030318804@nixpkgs.nixlore.dev>
In-Reply-To: <529404.rc4026825618@nixpkgs.nixlore.dev>
References: <529404@nixpkgs.nixlore.dev> <529404.rc4026825618@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/529404#discussion_r4030318804
X-GitHub-Login: GraysonTinker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/instant-messengers/telegram/telegram-desktop/default.nix b/pkgs/applications/networking/instant-messengers/telegram/telegram-desktop/default.nix
> @@ -43,15 +43,20 @@ stdenv.mkDerivation (finalAttrs: {
> [...]
> +      "--prefix"
> +      "LD_LIBRARY_PATH"
> +      ":"
> +      (lib.makeLibraryPath [
> +        geoclue2
> +        webkitgtk_4_1
> +      ])
> +    ]

Thanks for the pointer. That does indeed work; dropped the commit here so that this PR is just fixes.
