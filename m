From: "nixith" <nixith@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] nixos/vellum: fix missing attribute on empty settings
Date: Tue, 01 Sep 2026 22:19:10 +0000
Message-ID: <555427.rc3908926560@nixpkgs.nixlore.dev>
In-Reply-To: <555427.patch.6b67763b7255@nixpkgs.nixlore.dev>
References: <555427@nixpkgs.nixlore.dev> <555427.patch.6b67763b7255@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/555427#discussion_r3908926560
X-GitHub-Login: nixith
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/wayland/vellum.nix b/nixos/modules/services/wayland/vellum.nix
> @@ -67,15 +62,20 @@ in
>        after = [ "graphical-session.target" ];
>        partOf = [ "graphical-session.target" ];
>        wantedBy = [ "graphical-session.target" ];
> -      restartTriggers = [ config.environment.etc."xdg/vellum/config.toml".source ];
> +      restartTriggers = mkIf (cfg.settings != { }) [
> +        config.environment.etc."xdg/vellum/config.toml".source
> +      ];

this could just be a string, then users with mutable etc can just write changes and that should run the restart Trigger. I got the idea from pgadmin's module. This fix does work though.
