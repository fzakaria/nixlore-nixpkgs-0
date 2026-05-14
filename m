From: "marcin-serwin" <marcin-serwin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] signal-desktop: 8.8.0 -> 8.9.1
Date: Thu, 14 May 2026 14:14:27 +0000
Message-ID: <517800.rc3241943217@nixpkgs.nixlore.dev>
In-Reply-To: <517800.rc3238129072@nixpkgs.nixlore.dev>
References: <517800@nixpkgs.nixlore.dev> <517800.rc3238129072@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/517800#discussion_r3241943217
X-GitHub-Login: marcin-serwin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/si/signal-desktop/package.nix b/pkgs/by-name/si/signal-desktop/package.nix
> @@ -339,15 +329,12 @@ stdenv.mkDerivation (finalAttrs: {
> [...]
> -      [
> -        agpl3Only
> -
> -        # Various npm packages
> -        free
> -      ]
> -      ++ lib.optional withAppleEmojis unfree;
> +    license = with lib.licenses; [

Compound licenses are not present in the stable branch so that change will make it harder to backport. I would wait until 25.11 is EOL.
