From: "imnotpoz" <imnotpoz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] nixos/vellum: fix missing attribute on empty settings
Date: Tue, 13 Oct 2026 18:41:25 +0000
Message-ID: <555427.rc4262606101@nixpkgs.nixlore.dev>
In-Reply-To: <555427.rc4258589279@nixpkgs.nixlore.dev>
References: <555427@nixpkgs.nixlore.dev> <555427.rc4258589279@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/555427#discussion_r4262606101
X-GitHub-Login: imnotpoz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/wayland/vellum.nix b/nixos/modules/services/wayland/vellum.nix
> @@ -67,15 +64,18 @@ in
>        after = [ "graphical-session.target" ];
>        partOf = [ "graphical-session.target" ];
>        wantedBy = [ "graphical-session.target" ];
> -      restartTriggers = [ config.environment.etc."xdg/vellum/config.toml".source ];
> +      restartTriggers = [ "/etc/xdg/vellum/config.toml" ];

thank you for the explanation! changed it back to `config.environment.etc."xdg/vellum/config.toml".source`
