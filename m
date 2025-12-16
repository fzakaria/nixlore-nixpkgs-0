From: "ilya-fedin" <ilya-fedin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: kdePackages.kdenlive: Settings schema 'org.gtk.Settings.FileChooser' is not installed
Date: Tue, 16 Dec 2025 15:23:02 +0000
Message-ID: <469503.c3661103476@nixpkgs.nixlore.dev>
In-Reply-To: <469503@nixpkgs.nixlore.dev>
References: <469503@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/469503#issuecomment-3661103476
X-GitHub-Login: ilya-fedin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Just tested setting XDG_CURRENT_DESKTOP, unfortunately not working for me, still crashes as before.

I don't know what your config is but it's for those using a GTK-based environment where the crashing file chooser is chosen automatically and xdg-desktop-portal is configured by the desktopManager module. If you have set `QT_QPA_PLATFORMTHEME=gtk3` manually (or otherwise explicitly with some nix module) or xdg-desktop-portal isn't configured, it will just continue to behave as before.

> Is [this](https://github.com/trialuser02/qt6ct) the qt6ct you're talking about? Appears archived on Github...?

It's moved to another git server since github suspended the author account due to the sanctions and automatically archived all his repos. Basically, you just set `qt.platformTheme = "qt5ct";` in your config and nix figures everything else on its own, you will have a GUI app to configure Qt after system rebuild which you can open either from the applications menu or from terminal with `qt5ct` (for Qt 5) or `qt6ct` (for Qt 6)
