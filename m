From: "nipsy" <nipsy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: pwvucontrol: gtk4 theming possibly broken along with LEDs
Date: Sun, 25 Jan 2026 19:35:32 +0000
Message-ID: <479501.c3797135284@nixpkgs.nixlore.dev>
In-Reply-To: <479501@nixpkgs.nixlore.dev>
References: <479501@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/479501#issuecomment-3797135284
X-GitHub-Login: nipsy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I ran across [this comment](https://github.com/NixOS/nixpkgs/issues/274554#issuecomment-1932302164) in #274554 which I think sheds some more light on all of this.  I also found [this still open issue](https://github.com/nix-community/home-manager/issues/7113#issuecomment-3556166692) in Home Manager which talks about using ```gtk.gtk4.theme = null;``` as suggested by @Guanran928 above.

Sadly, the xorg packages were broken recently for amdgpu users as I described in #483585.  Funny enough, I went ahead and switched back to sway under wayland temporarily as a result, and with this as my current GTK related HM configuration:

```
{ pkgs, ... }:
{
  dconf.settings."org/gnome/desktop/interface" = {
    color-scheme = "prefer-dark";
    gtk-theme = "Adwaita";
  };

  gtk = {
    colorScheme = "dark";
    enable = true;

    gtk3 = {
      colorScheme = "dark";
      extraConfig.gtk-application-prefer-dark-theme = 1;
    };

    gtk4 = {
      colorScheme = "dark";
      extraConfig.gtk-application-prefer-dark-theme = 1;
    };

    iconTheme = {
      name = "Adwaita";
      package = pkgs.adwaita-icon-theme;
    };

    theme = {
      name = "Adwaita";
      package = pkgs.gnome-themes-extra;
    };
  };
}
```

under wayland at least, pwvucontrol is displaying in dark mode correctly, without the LED's unfortunately still.  And this is also with the broken, nonexistent theme settings currently getting specified (since I'm not setting theme to null currently):

```
% cat ~/.config/gtk-4.0/gtk.css
/**
 * GTK 4 reads the theme configured by gtk-theme-name, but ignores it.
 * It does however respect user CSS, so import the theme from here.
**/
@import url("file:///nix/store/26g34n9khm513yvsz37199v7wcs4iwww-gnome-themes-extra-3.28/share/themes/Adwaita/gtk-4.0/gtk.css");
```

I was thinking this is sort of working now because of the wayland xdg-portal-gtk stuff possibly causing it to work, even with non-flatpack based applications, by accident almost?  Total conjecture of course.

I can try xorg again once the amdgpu driver is fixed to see if @jtojnar's comment from above helps at all under xorg with any of this.
