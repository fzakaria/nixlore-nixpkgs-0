From: "shojoramune" <shojoramune@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: bottles: missing nautilus dependency
Date: Thu, 21 Aug 2025 07:48:09 +0000
Message-ID: <435320.c3209400483@nixpkgs.nixlore.dev>
In-Reply-To: <435320@nixpkgs.nixlore.dev>
References: <435320@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/435320#issuecomment-3209400483
X-GitHub-Login: shojoramune
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

That could be it. I did have to mess around with portals to get screensharing to work. For context, I use niri-flake as a home-manager module, which preconfigures portals and [other stuff](https://github.com/sodiboo/niri-flake?tab=readme-ov-file#additional-notes), but then I also had to configure portals at the system level to get screensharing to work:

configuration.nix:
```nix
nixpkgs.overlays = [ inputs.niri.overlays.niri ];
xdg.portal = {
    enable = true;
    # configPackages = [ pkgs.gnome-session ]; # doesn't help bottles
    config.common.default = "gnome";
    extraPortals = [
      pkgs.xdg-desktop-portal-gnome
    ];
  };
```

In that case it's probably not something the bottles package needs to worry about.
