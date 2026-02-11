From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sdl3: use yad instead of zenity to reduce closure size
Date: Wed, 11 Feb 2026 14:48:47 +0000
Message-ID: <489428.rc2793713787@nixpkgs.nixlore.dev>
In-Reply-To: <489428.patch.4d99555f2643@nixpkgs.nixlore.dev>
References: <489428@nixpkgs.nixlore.dev> <489428.patch.4d99555f2643@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/489428#discussion_r2793713787
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/sd/sdl3/package.nix b/pkgs/by-name/sd/sdl3/package.nix
> @@ -92,11 +92,12 @@ stdenv.mkDerivation (finalAttrs: {
> [...]
> +    # Use `yad` -- gtk3 fork of zenity, to not pollute result with gtk4
>      + lib.optionalString waylandSupport ''
>        substituteInPlace src/dialog/unix/SDL_zenitymessagebox.c \
> -        --replace-fail '"zenity"' '"${lib.getExe zenity}"'
> +        --replace-fail '"zenity"' '"${lib.getExe yad}"'
>        substituteInPlace src/dialog/unix/SDL_zenitydialog.c \
> -        --replace-fail '"zenity"' '"${lib.getExe zenity}"'
> +        --replace-fail '"zenity"' '"${lib.getExe yad}"'

```suggestion
```
