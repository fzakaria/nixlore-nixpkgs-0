From: "marcin-serwin" <marcin-serwin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] signal-desktop: 8.8.0 -> 8.9.1
Date: Fri, 08 May 2026 15:45:42 +0000
Message-ID: <517800.rc3209752738@nixpkgs.nixlore.dev>
In-Reply-To: <517800.patch.d54c1af4af30@nixpkgs.nixlore.dev>
References: <517800@nixpkgs.nixlore.dev> <517800.patch.d54c1af4af30@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/517800#discussion_r3209752738
X-GitHub-Login: marcin-serwin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/si/signal-desktop/package.nix b/pkgs/by-name/si/signal-desktop/package.nix
> @@ -38,34 +39,23 @@ let
> [...]
> +    # Emoji font files will bee added in `postFetch` if `withAppleEmojis` is enabled. They
> +    # are fetched separatly below.
> +    postFetch = ''
> +      rm $out/fonts/emoji.woff2
> +    '';
> +  };
> +
> +  emoji = fetchurl {

I'd give it a bit more descriptive name
```suggestion
  apple-emoji = fetchurl {
```
