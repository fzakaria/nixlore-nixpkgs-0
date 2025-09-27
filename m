From: "sodiboo" <sodiboo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/niri: add xwayland-satellite option
Date: Sat, 27 Sep 2025 09:48:16 +0000
Message-ID: <442948.c3341456852@nixpkgs.nixlore.dev>
In-Reply-To: <442948@nixpkgs.nixlore.dev>
References: <442948@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/442948#issuecomment-3341456852
X-GitHub-Login: sodiboo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> This is simply redundant, as all it does is adding the package to `environment.systemPackages`. There's no need for extra abstraction. Users can perfectly do `environment.systemPackages = [ pkgs.xwayland-sattelite ];` fine.

it's worth noting that this is also exactly what the [`services.desktopManager.cosmic.xwayland.enable`](https://search.nixos.org/options?channel=25.05&show=services.desktopManager.cosmic.xwayland.enable) option does. (just with xwayland instead of xwayland-satellite)

(some of the other compositors use it for a compile flag, but not all, not cosmic)

arguably, that's also unnecessary for cosmic then? but i think there is value in this option existing for the reason that it can be on by default. that way, just as users can already enable cosmic and automatically get xwayland without having to think about it; users can also enable just niri and automatically get xwayland-satellite without having to think about it.

if it were not on by default. then i agree. there is absolutely no reason to have this option. it'd be redundant.
