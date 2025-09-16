From: "sodiboo" <sodiboo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/niri: add xwayland-satellite option
Date: Tue, 16 Sep 2025 01:41:03 +0000
Message-ID: <442948.r3226735502@nixpkgs.nixlore.dev>
In-Reply-To: <442948@nixpkgs.nixlore.dev>
References: <442948@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/442948#pullrequestreview-3226735502
X-GitHub-Login: sodiboo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

i'm slightly hesitant about this option, because the "preferred" method is to specify it in niri's config file. niri doesn't strictly need `xwayland-satellite` to be in `PATH` and in fact on my system i'd prefer it not to be present in PATH, and only passed in the config file.

though, nixpkgs has no (and likely won't have any) facilities for configuring niri. i do maintain an exhaustive config mapping, [where you can specify the path to xwayland-satellite](https://github.com/sodiboo/niri-flake/blob/main/docs.md#programsnirisettingsxwayland-satellitepath), and that feels cleaner than adding it globally.

without my settings module, i think this option is totally fine to have though.

but combined with my settings module (when i properly integrate it with the nixpkgs module), i would want to "hijack" the xwayland-satellite option here to point to the settings of niri. mainly, means i need to be able to disable it. this is most easily done by moving this addition into a separate file (like `programs/wayland/niri/xwayland-satellite.nix`). then, i can add it to `disabledModules` and provide the same options scoped to just the config file.

and, besides moving into a separate file for easier replacement, this option should probably be enabled by default. this would match behaviour of:
- `programs.wayfire.xwayland.enable`
- `programs.sway.xwayland.enable`
- `programs.river.xwayland.enable`
- `programs.hyprland.xwayland.enable`
- `services.desktopManager.cosmic.xwayland.enable`

and not only does it match the behaviour of those options, but niri enables xwayland-satellite support by default (see [the wiki](https://yalter.github.io/niri/Configuration%3A-Miscellaneous.html#xwayland-satellite)). most users probably expect it to be enabled anyways. if it's *not* going to be enabled by default, then i think there's questionable utility in adding this option at all (since it's no easier to enable an option than to add the package manually); but if it's enabled by default, then yeah, it's better for most users and it can easily be disabled.

---

i think this should be:

- renamed to `xwayland-satellite` instead of `xwaylandSatellite`
- moved into a separate file so it can be more easily replaced with a module that implements it through the config file
- enabled by default

and then i'm totally okay with it.
