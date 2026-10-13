From: "Moraxyc" <Moraxyc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] chatgpt: use gitMinimal as fallback
Date: Tue, 13 Oct 2026 07:39:23 +0000
Message-ID: <573415.rc4255952092@nixpkgs.nixlore.dev>
In-Reply-To: <573415.patch.11046c705049@nixpkgs.nixlore.dev>
References: <573415@nixpkgs.nixlore.dev> <573415.patch.11046c705049@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/573415#discussion_r4255952092
X-GitHub-Login: Moraxyc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ch/chatgpt/package.nix b/pkgs/by-name/ch/chatgpt/package.nix
> @@ -224,13 +225,13 @@ stdenv.mkDerivation (finalAttrs: {
> [...]
> -          gitMinimal
>            lsb-release
>            nodejs-slim
>            nodejs-slim.npm
>            xdg-utils
>          ]
>        } \
> +      --suffix PATH : ${lib.makeBinPath [ gitMinimal ]} \

Only these two lines are required. Please remove all other modifications.
