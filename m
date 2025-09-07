From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/file-roller: drop and remove from GNOME module
Date: Sun, 07 Sep 2025 09:50:16 +0000
Message-ID: <440775.rc2328601094@nixpkgs.nixlore.dev>
In-Reply-To: <440775.patch.d9c509a60d5b@nixpkgs.nixlore.dev>
References: <440775@nixpkgs.nixlore.dev> <440775.patch.d9c509a60d5b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/440775#discussion_r2328601094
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

Thanks. I had just this in mind.

I would keep the NixOS module for now since the program contains a D-Bus service, which I believe is preferable to be registered using `services.dbus.packages` (though `environment.systemPackages` also seems sufficient).
