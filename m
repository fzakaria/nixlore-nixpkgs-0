From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/file-roller: drop and remove from GNOME module
Date: Sun, 07 Sep 2025 15:22:18 +0000
Message-ID: <440775.rc2328727928@nixpkgs.nixlore.dev>
In-Reply-To: <440775.rc2328601094@nixpkgs.nixlore.dev>
References: <440775@nixpkgs.nixlore.dev> <440775.rc2328601094@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/440775#discussion_r2328727928
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/desktop-managers/gnome.nix b/nixos/modules/services/desktop-managers/gnome.nix
> @@ -482,7 +482,6 @@ in
>        # enable that program module if the package hasn't been excluded
>        # through `environment.gnome.excludePackages`
>        programs.evince.enable = notExcluded pkgs.evince;
> -      programs.file-roller.enable = notExcluded pkgs.file-roller;

From what I can tell, packages with dbus services don't need to be explicitly added to `services.dbus.packages` to work since they are wrapped to see their own `$out/share` directory. 

At least in GNOME, most adwaita applications ship their own dbus services and I've never had to set them in `dbus.packages` myself for them to work (`pika-backup` is a good example where I've been able to get automated backups via dbus)

The NixOS module is also a relic of a much older time, it was renamed from the gnome3 module in 2019 and hasn't seen any changes besides being able to override `cfg.package` if we look at the git blame. 

From what I can tell, if file-roller really needs to be placed in `dbus.packages` in other desktops or for an edge use-case it can be placed there by the user or desktop modules can place it there themselves, but first we will have to know if it's needed or not.
