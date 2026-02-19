From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] electron.wrapElectronHook: init
Date: Thu, 19 Feb 2026 21:43:14 +0000
Message-ID: <487711.rc2830306445@nixpkgs.nixlore.dev>
In-Reply-To: <487711.patch.e32b73dec8b6@nixpkgs.nixlore.dev>
References: <487711@nixpkgs.nixlore.dev> <487711.patch.e32b73dec8b6@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/487711#discussion_r2830306445
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/si/signal-desktop/package.nix b/pkgs/by-name/si/signal-desktop/package.nix
> @@ -104,12 +103,14 @@ stdenv.mkDerivation (finalAttrs: {
> [...]
>      python3
>      jq
>    ];
> -  buildInputs = (lib.optional (!withAppleEmojis) noto-fonts-color-emoji-png);
> +  buildInputs = [
> +    electron.electronWrapHook
> +  ]
> +  ++ (lib.optional (!withAppleEmojis) noto-fonts-color-emoji-png);

```suggestion
  ++ lib.optional (!withAppleEmojis) noto-fonts-color-emoji-png;
```
