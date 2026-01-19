From: "nipsy" <nipsy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: pwvucontrol: gtk4 theming possibly broken along with LEDs
Date: Mon, 19 Jan 2026 19:13:20 +0000
Message-ID: <479501.c3769761676@nixpkgs.nixlore.dev>
In-Reply-To: <479501@nixpkgs.nixlore.dev>
References: <479501@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/479501#issuecomment-3769761676
X-GitHub-Login: nipsy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Well, I went from the configuration I posted above to an identical one to what you provided:

```
{ pkgs, ... }:
{
  dconf.settings."org/gnome/desktop/interface" = {
    color-scheme = "prefer-dark";
  };

  gtk = {
    enable = true;

    gtk4.theme = null;

    iconTheme = {
      name = "Adwaita";
      package = pkgs.adwaita-icon-theme;
    };

    theme = {
      name = "Adwaita-dark";
      package = pkgs.gnome-themes-extra;
    };
  };
}
```

Same exact result.  Bright white theme, no LED's.  So apparently there's some interaction occurring here beyond what Home Manager is attempting to do.
