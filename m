From: "JohnRTitor" <JohnRTitor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/noctalia-greeter: support services.displayManager.defaultSession
Date: Mon, 07 Sep 2026 04:33:00 +0000
Message-ID: <560749.rc3946567334@nixpkgs.nixlore.dev>
In-Reply-To: <560749.patch.ad0260f38909@nixpkgs.nixlore.dev>
References: <560749@nixpkgs.nixlore.dev> <560749.patch.ad0260f38909@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/560749#discussion_r3946567334
X-GitHub-Login: JohnRTitor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/display-managers/noctalia-greeter.nix b/nixos/modules/services/display-managers/noctalia-greeter.nix
> @@ -93,9 +93,15 @@ in
> [...]
>        ];
>  
> -      services.displayManager.noctalia-greeter.settings.cursor = mkIf (cfg.cursorTheme.package != null) {
> -        theme = mkDefault cfg.cursorTheme.name;
> -        path = mkDefault "${cfg.cursorTheme.package}/share/icons";
> +      services.displayManager.noctalia-greeter.settings = {
> +        session.default = mkIf (
> +          config.services.displayManager.defaultSession != null

I think you can drop the condition here?
