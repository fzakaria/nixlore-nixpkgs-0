From: "JohnRTitor" <JohnRTitor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/xwayland-satellite: init
Date: Mon, 15 Sep 2025 04:56:48 +0000
Message-ID: <440765.rc2347876066@nixpkgs.nixlore.dev>
In-Reply-To: <440765.rc2344881666@nixpkgs.nixlore.dev>
References: <440765@nixpkgs.nixlore.dev> <440765.rc2344881666@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/440765#discussion_r2347876066
X-GitHub-Login: JohnRTitor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/x11/xwayland-satellite.nix b/nixos/modules/services/x11/xwayland-satellite.nix
> @@ -0,0 +1,29 @@
> [...]
> +  };
> +
> +  config = lib.mkIf cfg.enable {
> +    environment.systemPackages = [ cfg.package ];
> +
> +    systemd = {
> +      packages = [ cfg.package ];
> +      user.services.xwayland-satellite.wantedBy = [ "graphical-session.target" ];

Yes, for NixOS system to pick up a service file provided by a package, it needs to be:

1. in `systemd.packages`
2. overriden somehow (ie. https://github.com/NixOS/nixpkgs/blob/58f1fb5d975ec1dbbb91ec36116b73ca0c5ea2c5/nixos/modules/services/wayland/hypridle.nix#L22)
