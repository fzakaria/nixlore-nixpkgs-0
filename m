From: "Aleksanaa" <Aleksanaa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Revert "nixos/niri: add nautilus to systemPackages"
Date: Thu, 04 Dec 2025 08:20:50 +0000
Message-ID: <467223.c3610825448@nixpkgs.nixlore.dev>
In-Reply-To: <467223@nixpkgs.nixlore.dev>
References: <467223@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/467223#issuecomment-3610825448
X-GitHub-Login: Aleksanaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> First of all, yes, I am perfectly aware that Niri's author recommends Nautilus as the "default" file manager, just as much as he recommends `mako`, `plasma-polkit-agent`, and `xwayland-satellite` on that very same page. Are we going to make all of them the default for everyone? If a user is having issues with their portals/notification/authentication/xwayland, they're more than welcome to follow YaLTeR's suggestion and install those packages on their own. But Niri is not responsible for making sure those are installed by default.

This is not the same thing at all. Whether `mako` or `xwayland-satellite`, they are only on the recommendation list, not part of the correctness. (And when they don't exist, the problem clearly points to a solution.) While the portal is already part of the correctness we guarantee, as we have decided in this module. So at this point, I don't think there is anything wrong with following upstream default or the default of `xdg-desktop-portal-gnome`, which is also the easiest way to solve the problem.

> Secondly, even if the goal is to improve usability, there are standard module mechanisms (service path, wrapped runtime environment, requiredPackages) that allow portals to use Nautilus without forcing it onto the user’s global system profile. Adding it to `systemPackages` is arguably THE most user unfriendly approach to tackle this.

The way `xdg-desktop-portal-gnome` starts `nautilus` is through dbus, which is why `nautilus` is not added to its wrapper, instead of installing globally. 

And reverting it is imo not the best choice, arguably the worst. You can propose any better solution, but raising this issue (again) for users to solve is not what I want to see.
