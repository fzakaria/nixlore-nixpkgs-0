From: "keenanweaver" <keenanweaver@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] openjk: 0-unstable-2025-10-09 -> 0-unstable-2026-09-29
Date: Sun, 11 Oct 2026 18:38:56 +0000
Message-ID: <572507.rc4242731487@nixpkgs.nixlore.dev>
In-Reply-To: <572507.rc4242711038@nixpkgs.nixlore.dev>
References: <572507@nixpkgs.nixlore.dev> <572507.rc4242711038@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/572507#discussion_r4242731487
X-GitHub-Login: keenanweaver
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/op/openjk/package.nix b/pkgs/by-name/op/openjk/package.nix
> @@ -2,121 +2,126 @@
> [...]
> +          install -Dm644 $src/shared/icons/PNG/sp$size.png \
> +            $out/share/icons/hicolor/''${size}x''${size}/apps/openjk_sp.png
> +          install -Dm644 $src/shared/icons/PNG/jo$size.png \
> +            $out/share/icons/hicolor/''${size}x''${size}/apps/openjo_sp.png
> +        done
> +
> +        install -Dm644 -t $out/share/applications \
> +          ${desktopItems.jamp}/share/applications/* \

Something like this?

``` nix
install -Dm644 -t $out/share/applications ${
  lib.concatMapStringsSep " " (item: "${item}/share/applications/*") (lib.attrValues desktopItems)
}
```
