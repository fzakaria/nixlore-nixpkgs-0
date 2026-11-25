From: "thunze" <thunze@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/gnome: register gnome packages for dbus
Date: Wed, 25 Nov 2026 22:54:32 +0000
Message-ID: <585391.c7176925940@nixpkgs.nixlore.dev>
In-Reply-To: <585391@nixpkgs.nixlore.dev>
References: <585391@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/585391#issuecomment-7176925940
X-GitHub-Login: thunze
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> A module for a package that doesn't add the derivation to either the system or the user profile, will now need to add the derivation to `services.dbus.packages` to expose its session services.
> Packages that ship system services or policies will now always need to be added to `services.dbus.packages`.

I might be misunderstanding something, but with the changes in https://github.com/NixOS/nixpkgs/pull/573943, adding packages that are currently in `environment.systemPackages` also to `services.dbus.packages` (which is what this PR is doing) is only necessary for those that carry system services or policies, not for session services, correct?

If yes, from what I can tell (nix-locate), only gdm and gnome-remote-desktop should be affected, both of which are already added to `services.dbus.packages`. So are the changes in this PR even necessary?
