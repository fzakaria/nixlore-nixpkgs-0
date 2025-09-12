From: "sodiboo" <sodiboo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/xwayland-satellite: init
Date: Fri, 12 Sep 2025 16:47:37 +0000
Message-ID: <440765.rc2344881666@nixpkgs.nixlore.dev>
In-Reply-To: <440765.patch.cd8207d62fc2@nixpkgs.nixlore.dev>
References: <440765@nixpkgs.nixlore.dev> <440765.patch.cd8207d62fc2@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/440765#discussion_r2344881666
X-GitHub-Login: sodiboo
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

[Isn't this already configured in the service file?](https://github.com/Supreeeme/xwayland-satellite/blob/970728d0d9d1eada342bb8860af214b601139e58/resources/xwayland-satellite.service#L15) Does it need to be duplicated?
