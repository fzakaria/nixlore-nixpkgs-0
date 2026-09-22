From: "pancaek" <pancaek@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] convertwithmoss: init at 20.3.0
Date: Tue, 22 Sep 2026 14:58:48 +0000
Message-ID: <470158.rc4073093258@nixpkgs.nixlore.dev>
In-Reply-To: <470158.patch.7dfe637dbbef@nixpkgs.nixlore.dev>
References: <470158@nixpkgs.nixlore.dev> <470158.patch.7dfe637dbbef@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/470158#discussion_r4073093258
X-GitHub-Login: pancaek
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/co/convertwithmoss/package.nix b/pkgs/by-name/co/convertwithmoss/package.nix
> @@ -0,0 +1,84 @@
> [...]
> +
> +    mkdir -p $out/share/convertwithmoss
> +    install -Dm644 target/lib/* $out/share/convertwithmoss
> +
> +    mkdir -p $out/share/{applications,metainfo}
> +    install -Dm644 linux/de.mossgrabers.ConvertWithMoss.desktop $out/share/applications
> +    install -Dm644 linux/de.mossgrabers.ConvertWithMoss.appdata.xml $out/share/metainfo
> +    install -Dm644 icons/convertwithmoss.png $out/share/icons/hicolor/1024x1024/apps/convertwithmoss.png

```suggestion
    install -Dm644 icons/convertwithmoss.png $out/share/icons/convertwithmoss.png
```
it's kind of buried in the issue at this point but 1024x1024 icon dir doesn't actually exist in the implementation of the icon spec rn (I originally made this mistake also) 

Not requesting changes because I don't want my review to stall this since I'll be away for a while
