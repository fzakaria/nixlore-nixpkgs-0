From: "sylfn" <sylfn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos/dconf: Allow locking dconf settings
Date: Sat, 16 May 2026 13:11:36 +0000
Message-ID: <520321.c4466946529@nixpkgs.nixlore.dev>
In-Reply-To: <520321@nixpkgs.nixlore.dev>
References: <520321@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/520321#issuecomment-4466946529
X-GitHub-Login: sylfn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Your issue seems to be misdirected, as NixOS (from nixpkgs repo) does not have `dconf.settings.${setting}` option, but [home-manager](https://github.com/nix-community/home-manager) does.

NixOS actually supports locking dconf options, even though the search.nixos.org search does not show it well. NixOS method of setting dconf is

```nix
programs.dconf.enable = true;
programs.dconf.profiles.user.databases = [
  {
    settings = {
      "org/gnome/desktop/a11y/interface".show-status-shapes = true;
    };
    lockAll = true; # lock all settings in this group
  }
  {
    settings = {
      "org/gnome/desktop/interface" = {
        clock-show-weekday = true;
        clock-format = "24h";
        show-battery-percentage = true;
      };
    };
    # lock only a subset of keys
    locks = [
      "/org/gnome/desktop/interface/clock-format"
      "/org/gnome/desktop/interface/show-battery-percentage"
    ];
  }
];
```

Note that if this method sets the default value (that can be accessed with dconf-editor). If settings are not locked, then the changes won't propagate to the users who changed them unless they reset to defaults.
