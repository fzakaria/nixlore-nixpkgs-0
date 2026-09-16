From: "r-vdp" <r-vdp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] 4th: fix build for structuredAttrs
Date: Wed, 16 Sep 2026 13:54:25 +0000
Message-ID: <529404.rc4026825618@nixpkgs.nixlore.dev>
In-Reply-To: <529404@nixpkgs.nixlore.dev>
References: <529404@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/529404#discussion_r4026825618
X-GitHub-Login: r-vdp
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

Why do you wrap the list of arguments into another list here? I'd expect just a list of strings here, not a list of lists of strings.
