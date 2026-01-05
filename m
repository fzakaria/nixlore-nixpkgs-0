From: "limwa" <limwa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/gnome: install xdg-user-dirs{,-gtk} systemd units
Date: Mon, 05 Jan 2026 15:41:02 +0000
Message-ID: <476727.rc2661932108@nixpkgs.nixlore.dev>
In-Reply-To: <476727.rc2660189785@nixpkgs.nixlore.dev>
References: <476727@nixpkgs.nixlore.dev> <476727.rc2660189785@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/476727#discussion_r2661932108
X-GitHub-Login: limwa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/desktop-managers/gnome.nix b/nixos/modules/services/desktop-managers/gnome.nix
> @@ -388,7 +388,11 @@ in
>        systemd.packages = [

In the OP, I mention "The packages are **kept** in environment.systemPackages so that [...]"

These packages were already on `environment.systemPackages`, but I decided that it would be best for them to remain there because users might want to manually run `xdg-user-dirs-update`. These packages are added to `systemd.packages` because we want to install the units.

And yes, it is a no-op
