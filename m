From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/file-roller: drop and remove from GNOME module
Date: Mon, 17 Nov 2025 02:44:44 +0000
Message-ID: <440775.rc2532489320@nixpkgs.nixlore.dev>
In-Reply-To: <440775.rc2328601094@nixpkgs.nixlore.dev>
References: <440775@nixpkgs.nixlore.dev> <440775.rc2328601094@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/440775#discussion_r2532489320
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/desktop-managers/gnome.nix b/nixos/modules/services/desktop-managers/gnome.nix
> @@ -482,7 +482,6 @@ in
>        # enable that program module if the package hasn't been excluded
>        # through `environment.gnome.excludePackages`
>        programs.evince.enable = notExcluded pkgs.evince;
> -      programs.file-roller.enable = notExcluded pkgs.file-roller;

Okay, I looked into it now. It works in `environment.systemPackages` because system path itself is in `services.dbus.packages`:

https://github.com/NixOS/nixpkgs/blob/24e8fbfa760413d84bf8abd4c2f93cffe12757ae/nixos/modules/services/system/dbus.nix#L136

And the dbus directories are linked to system path:

https://github.com/NixOS/nixpkgs/blob/24e8fbfa760413d84bf8abd4c2f93cffe12757ae/nixos/modules/services/system/dbus.nix#L109-L112

So `environment.systemPackages` should be sufficient everywhere.

I suppose the only use for `services.dbus.packages` is the unlikely case when you want to register a D-Bus service without adding a program on `PATH`.
