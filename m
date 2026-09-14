From: "ilya-fedin" <ilya-fedin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: keepassxc: no file selection dialog with "standard dialogs" set to "xdg desktop portal"
Date: Mon, 14 Sep 2026 15:37:50 +0000
Message-ID: <484558.c5666550564@nixpkgs.nixlore.dev>
In-Reply-To: <484558@nixpkgs.nixlore.dev>
References: <484558@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/484558#issuecomment-5666550564
X-GitHub-Login: ilya-fedin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The problem is keepassxc `prctl(PR_SET_DUMPABLE, 0)` that breaks portals (https://github.com/flatpak/xdg-desktop-portal/issues/1490, https://github.com/flatpak/xdg-desktop-portal/issues/785) and then Qt's architecture is such that xdg-desktop-portal file dialog support is made via a plugin on Qt Gui level, it can fallback to other file dialog plugins (and does that when Qt knows which file dialog plugin should this environment use) but it can't fallback to the built-in file dialog since it's on Qt Widgets level. I.e. it's multiple architectural issues in multiple projects with no simple fix (and likely there won't ever be any fix I guess) together leading to no file dialog at all and it's only possible to work around it by telling Qt to load a plugin from some DE via `XDG_CURRENT_DESKTOP `(`QT_QPA_PLATFORMTHEME` won't work since Qt reads it as final manual override while `xdgdesktopportal` plugin only reads the Qt's standard fallback logic), e.g. `XDG_CURRENT_DESKTOP=gtk3` to use the `gtk3` plugin for fallback.
