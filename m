From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nerd-fonts: fix attribute name for 'm+' font to be 'mplus' (#508908)
Date: Sun, 12 Apr 2026 06:35:30 +0000
Message-ID: <508958.rc3069093274@nixpkgs.nixlore.dev>
In-Reply-To: <508958.patch.2c7ab3b693e5@nixpkgs.nixlore.dev>
References: <508958@nixpkgs.nixlore.dev> <508958.patch.2c7ab3b693e5@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/508958#discussion_r3069093274
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/data/fonts/nerd-fonts/default.nix b/pkgs/data/fonts/nerd-fonts/default.nix
> @@ -15,8 +15,9 @@ let
>      name:
>      let
>        lowerName = lib.strings.toLower name;
> +      sanitised = lib.strings.replaceStrings [ "+" ] [ "plus" ] lowerName;

Let's make it more readable and avoid extra variables:

```suggestion
      sanitized = lib.pipe name [
        lib.strings.toLower
        (lib.strings.replaceStrings [ "+" ] [ "plus" ])
      ];
```

Also note the typo fixed above - it is `sanitized` and not `sanitised`.
