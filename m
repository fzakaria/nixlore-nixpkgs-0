From: "zierf" <zierf@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: qt6.qttools: Crash notification after user login
Date: Sat, 06 Jun 2026 02:22:44 +0000
Message-ID: <517705.c4637033968@nixpkgs.nixlore.dev>
In-Reply-To: <517705@nixpkgs.nixlore.dev>
References: <517705@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/517705#issuecomment-4637033968
X-GitHub-Login: zierf
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The issue shouldn't be closed yet.
I also encounter the `org.kde.kglobalaccel` error after login with _sddm_.

And it's not just _application-title-bar_, which supposedly received a workaround in `v0.9.1` by lowering the priority of
`/usr/lib/qt6/bin/qdbus` in https://github.com/antroids/application-title-bar/issues/91#issuecomment-4207934335.
The widget is attempting to use  `/nix/store/zsa2cby4blhn5sfxlwd4ham2574v1614-qttools-6.11.0/bin/qdbus` and crashes, despite the lower priority.

Other examples like [qdbus6 segfaults in version 6.11.0-1](https://gitlab.archlinux.org/archlinux/packaging/packages/qt6-tools/-/work_items/4) also keep crashing and I just updated my system.
So there is a deeper underlying problem than a broken widget.
```SH
$> qdbus org.freedesktop.portal.Desktop /org/freedesktop/portal/desktop org.freedesktop.portal.Settings.Read "org.freedesktop.appearance" "color-scheme"

1
zsh: segmentation fault (core dumped)  qdbus org.freedesktop.portal.Desktop /org/freedesktop/portal/desktop
```

I am not completely sure, what you meant by "_can be uninstall some mod to fix it_" (probably waiting for a fix and use something else). I removed the old KDE Store version and installed `application-title-bar` in `v0.9.1` from _nixpkgs_, hoping that the possible workaround would fix it. Unfortunately, this doesn't seem to be the case for NixOS.

There could be a working solution with [QDBusMetaObject: ensure custom types are normalized](https://codereview.qt-project.org/c/qt/qtbase/+/726211), but I am not entirely sure how to integrate this into my system.

---

```SH
$> nix-shell -p nix-info --run "nix-info -m"

 - system: `"x86_64-linux"`
 - host os: `Linux 7.0.10-cachyos-lto, NixOS, 26.11 (Zokor), 26.11.20260531.331800d`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.34.7`
 - nixpkgs: `/nix/store/3a2vdn5i7vd2wl654xs8nb52jf1v6cbh-source`
```
