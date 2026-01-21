From: "KainAlive" <KainAlive@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_COSMIC_Desktop:_Panel_and_Bar_do_not_show_some_icons_when_u?= =?utf-8?q?sing_the_COSMIC_icon_pack=E2=80=94no_icons_for_COSMIC_apps_appe?= =?utf-8?q?ar_when_using_another_icon_pack?=
Date: Wed, 21 Jan 2026 19:05:29 +0000
Message-ID: <428005.c3780672636@nixpkgs.nixlore.dev>
In-Reply-To: <428005@nixpkgs.nixlore.dev>
References: <428005@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/428005#issuecomment-3780672636
X-GitHub-Login: KainAlive
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Update:
I think I fixed it. It turned out I had following in one of my custom packages:
```nix
      postInstall = ''
        # Skip icon cache update during build
        export DESTDIR="/"
        sed -i '/gtk-update-icon-cache/d' build-aux/meson/postinstall.py
        sed -i '/update-desktop-database/d' build-aux/meson/postinstall.py

        # Create empty theme index if it doesn't exist
        touch $out/share/icons/hicolor/index.theme

        # Compile schemas if they exist
        if [ -d "$out/share/glib-2.0/schemas" ]; then
          glib-compile-schemas "$out/share/glib-2.0/schemas"
        fi
      '';
```

I am not sure what caused the issue here, but removing this fixed the icons on my laptop.
