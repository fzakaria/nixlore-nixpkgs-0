From: "thunze" <thunze@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/gnome: register gnome packages for dbus
Date: Thu, 26 Nov 2026 14:40:59 +0000
Message-ID: <585391.c7195170188@nixpkgs.nixlore.dev>
In-Reply-To: <585391@nixpkgs.nixlore.dev>
References: <585391@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/585391#issuecomment-7195170188
X-GitHub-Login: thunze
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yes, in principle, I totally agree: If some packages provide dbus system services/policies and we expect the set of these packages to change somewhat frequently, adding them all to `service.dbus.packages` could reduce maintenance burden.

However, assuming my approach to detecting dbus system service/policy files in package outputs is valid, none of the packages added to `environment.systemPackages` in the NixOS `gnome.nix` module provide any dbus system service/policy. Both gdm and gnome-remote-desktop are configured in separate modules.
