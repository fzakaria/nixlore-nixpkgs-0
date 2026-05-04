From: "dmkhitaryan" <dmkhitaryan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] flameshot: 13.3.0 -> 14.0rc1
Date: Mon, 04 May 2026 12:51:41 +0000
Message-ID: <507424.c4371187333@nixpkgs.nixlore.dev>
In-Reply-To: <507424@nixpkgs.nixlore.dev>
References: <507424@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/507424#issuecomment-4371187333
X-GitHub-Login: dmkhitaryan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Flameshot 14 also isn't working for some people on hyprland [flameshot-org/flameshot#4666](https://github.com/flameshot-org/flameshot/issues/4666) , [flameshot-org/flameshot#4639](https://github.com/flameshot-org/flameshot/issues/4639) from what I've seen people has issues on gnome, i3, hyprland, niri, ... KDE is probably the only DE that I don't see people reporting issue
>
> I have a repro in VM at [flameshot-org/flameshot#4639 (comment)](https://github.com/flameshot-org/flameshot/issues/4639#issuecomment-4366924611)

For X11 window managers, this is expected unfortunately, since you need to have portals with screenshot support, of which there are none to my knowledge (specifically for window managers; x11 desktop environments are fine). You have to enable "deprecated" screenshot method for X11 (which should be functionally equivalent to pre-v14), as well as the option to skip monitor selection. That gave properly working screenshotting on i3.

For GNOME, it's been rather rocky with Flameshot for quite some time due to design choices on GNOME side. This meant users 1) used workarounds like set a shortcut via dconf for `flameshot gui`; and 2) had issues with saving screenshots to clipboard. The former is still needed, while the latter issue was addressed in this version. Works as intended otherwise.

I have no comment about Hyprland as I never used it, but I gave it a run mid-writing this reply. On VM, I could not get it to work no matter what. On the other hand, I managed to get screenshots work on bare metal by forcing the usage of `wlr` portal for that purpose, as seen in the attached image. I got the idea from reading the issue here: https://github.com/hyprwm/xdg-desktop-portal-hyprland/issues/381
```Nix
xdg = {
    portal = {
      enable = true;
      wlr.enable = true;
      xdgOpenUsePortal = true;
      extraPortals = with pkgs; [
        xdg-desktop-portal-gtk
      ];

      config.hyprland = {
          default = [ "hyprland" "gtk" ];
          "org.freedesktop.impl.portal.Screenshot" = [ "wlr" ];
        };
    };
  };
  ```
https://github.com/user-attachments/assets/fbc4b624-de5f-4397-a1a0-8422381b97a5

I do wonder if it is really the package itself, the way it is packaged in Nixpkgs, the Hyprland portal, or perhaps a mix of everything. That said, if none of the solutions here help with making the software work for a large enough number of people, I am not opposed to reverting it for now. It's just that eventually v14 will come out as a release version and it will still very likely use portals.
