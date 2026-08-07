From: "dtomvan" <dtomvan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pandora-launcher: add packages needed for sandboxing support
Date: Fri, 07 Aug 2026 23:29:06 +0000
Message-ID: <549761.rc3739353368@nixpkgs.nixlore.dev>
In-Reply-To: <549761.patch.b45f2c42c2c5@nixpkgs.nixlore.dev>
References: <549761@nixpkgs.nixlore.dev> <549761.patch.b45f2c42c2c5@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/549761#discussion_r3739353368
X-GitHub-Login: dtomvan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/pa/pandora-launcher/package.nix b/pkgs/by-name/pa/pandora-launcher/package.nix
> @@ -106,6 +113,8 @@ symlinkJoin {
>          pciutils # need lspci
>          xrandr # needed for LWJGL [2.9.2, 3) https://github.com/LWJGL/lwjgl/issues/128
>        ]
> +      ++ lib.optional sandboxSupport bubblewrap
> +      ++ lib.optional sandboxSupport xdg-dbus-proxy

```suggestion
      ++ lib.optionals sandboxSupport [ bubblewrap  xdg-dbus-proxy ]
```
