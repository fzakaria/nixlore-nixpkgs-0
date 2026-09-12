From: "ilya-fedin" <ilya-fedin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] telegram-desktop: 7.1.5 -> 7.2.8
Date: Sat, 12 Sep 2026 21:40:32 +0000
Message-ID: <562377.rc3997735436@nixpkgs.nixlore.dev>
In-Reply-To: <562377.patch.8b6733072abc@nixpkgs.nixlore.dev>
References: <562377@nixpkgs.nixlore.dev> <562377.patch.8b6733072abc@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/562377#discussion_r3997735436
X-GitHub-Login: ilya-fedin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/instant-messengers/telegram/telegram-desktop/unwrapped.nix b/pkgs/applications/networking/instant-messengers/telegram/telegram-desktop/unwrapped.nix
> @@ -93,6 +95,12 @@ stdenv.mkDerivation (finalAttrs: {
>      kcoreaddons
>      hunspell
>    ]
> +  ++ lib.optionals (finalAttrs.pname == "telegram-desktop-unwrapped" && stdenv.hostPlatform.isLinux) [

Why do you check pname? Doesn't it make sense add new deps to the existing blocks so that forks can automatically use them when they're updated like it was with all previous new deps?
