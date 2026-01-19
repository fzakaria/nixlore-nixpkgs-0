From: "Guanran928" <Guanran928@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: pwvucontrol: gtk4 theming possibly broken along with LEDs
Date: Mon, 19 Jan 2026 09:53:22 +0000
Message-ID: <479501.c3767429438@nixpkgs.nixlore.dev>
In-Reply-To: <479501@nixpkgs.nixlore.dev>
References: <479501@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/479501#issuecomment-3767429438
X-GitHub-Login: Guanran928
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is my config for GTK's dark mode (in home-manager). Maybe you could try it out?

```nix
{ pkgs, ... }:
{
  gtk = {
    enable = true;

    # This breaks libadwaita's theming.
    gtk4 = {
      theme = null;
    };

    iconTheme = {
      name = "Adwaita";
      package = pkgs.adwaita-icon-theme;
    };

    theme = {
      name = "Adwaita-dark";
      package = pkgs.gnome-themes-extra;
    };
  };

  dconf.settings."org/gnome/desktop/interface" = {
    color-scheme = "prefer-dark";
  };
}
```
