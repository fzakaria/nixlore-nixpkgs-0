From: "whispersofthedawn" <whispersofthedawn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] nixos/vellum: fix missing attribute on empty settings
Date: Tue, 13 Oct 2026 12:26:33 +0000
Message-ID: <555427.rc4258589279@nixpkgs.nixlore.dev>
In-Reply-To: <555427.patch.6b67763b7255@nixpkgs.nixlore.dev>
References: <555427@nixpkgs.nixlore.dev> <555427.patch.6b67763b7255@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/555427#discussion_r4258589279
X-GitHub-Login: whispersofthedawn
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

> oh, forgot that this:
> 
> > * Make the restart trigger conditional on the generated config. The fixed `/etc` string doesn’t track content changes:
> >   ```nix
> >   restartTriggers = lib.optionals (cfg.settings != { }) [
> >     config.environment.etc."xdg/vellum/config.toml".source
> >   ];
> >   ```
> 
> was changed because of this comment: [#555427 (comment)](https://github.com/NixOS/nixpkgs/pull/555427#discussion_r3908926560)
> 
> (also some discussion about this in #558925)

unfortunately, no, grey is right. i just tested it, and the solution where you just write `"/etc/xdg/vellum/config.toml"` doesn't work. this is because switch-to-configuration just checks the raw content of the X-Restart-Triggers list, it doesn't read file contents. this isn't mapped to a native systemd feature. so the best you can do is what is in grey's codeblock there.
