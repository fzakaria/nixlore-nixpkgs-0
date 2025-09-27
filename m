From: "sodiboo" <sodiboo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/niri: add xwayland-satellite option
Date: Sat, 27 Sep 2025 09:52:56 +0000
Message-ID: <442948.c3341459532@nixpkgs.nixlore.dev>
In-Reply-To: <442948@nixpkgs.nixlore.dev>
References: <442948@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/442948#issuecomment-3341459532
X-GitHub-Login: sodiboo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > this is most easily done by moving this addition into a separate file (like `programs/wayland/niri/xwayland-satellite.nix`)
> 
> So I should create a new `niri` folder and migrate the current module to `niri/default.nix`?

I suppose. Something like that, yeah. It feels weird to promote it to a directory when nothing else is? But it doesn't matter too much :shrug:

> > this option should probably be enabled by default.
> 
> I initially left this on by default, but the xwayland service in the module was disabled so I turned it off.
> 
> https://github.com/NixOS/nixpkgs/blob/1543ecffbd1122d3e8e4b65d07c7451d2ca50166/nixos/modules/programs/wayland/niri.nix#L46

That's disabled because it's not compatible with niri. Adding the `xwayland` package provides no benefit to niri; it cannot use `xwayland`, only `xwayland-satellite`. This is the only reason.
