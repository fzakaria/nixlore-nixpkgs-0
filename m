From: "max-amb" <max-amb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nwg-look: move icon to spec-compliant location
Date: Sat, 14 Mar 2026 00:57:11 +0000
Message-ID: <496414.rc2934386834@nixpkgs.nixlore.dev>
In-Reply-To: <496414.patch.41f2ffad2426@nixpkgs.nixlore.dev>
References: <496414@nixpkgs.nixlore.dev> <496414.patch.41f2ffad2426@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/496414#discussion_r2934386834
X-GitHub-Login: max-amb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/nw/nwg-look/package.nix b/pkgs/by-name/nw/nwg-look/package.nix
> @@ -47,15 +47,11 @@ buildGoModule (finalAttrs: {
> [...]
> -    mkdir -p $out/share/applications
> -    mkdir -p $out/share/pixmaps
> -    mkdir -p $out/share/icons
>      cp stuff/main.glade $out/share/nwg-look/
>      cp langs/* $out/share/nwg-look/langs
> -    cp stuff/nwg-look.desktop $out/share/applications
> -    cp stuff/nwg-look.svg $out/share/pixmaps
> +    install -D stuff/nwg-look.desktop -t $out/share/applications

```suggestion
    install -D -m 644 stuff/nwg-look.desktop -t $out/share/applications
```
Should work
