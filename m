From: "limwa" <limwa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/gnome: don't restart gnome-session-monitor.service on switch
Date: Sun, 16 Aug 2026 23:20:06 +0000
Message-ID: <536457.rc3793059706@nixpkgs.nixlore.dev>
In-Reply-To: <536457.rc3749526270@nixpkgs.nixlore.dev>
References: <536457@nixpkgs.nixlore.dev> <536457.rc3749526270@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/536457#discussion_r3793059706
X-GitHub-Login: limwa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/desktop-managers/gnome.nix b/nixos/modules/services/desktop-managers/gnome.nix
> @@ -400,6 +400,15 @@ in
>          pkgs.xdg-user-dirs-gtk # Used to create the default bookmarks
>        ];
>  
> +      # Restarting this unit terminates the active GNOME session.
> +      systemd.user.services.gnome-session-monitor = {
> +        restartIfChanged = false;
> +        overrideStrategy = "asDropin";

Done!
