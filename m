From: "iynaix" <iynaix@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/noctalia-greeter: support services.displayManager.defaultSession
Date: Mon, 07 Sep 2026 13:54:43 +0000
Message-ID: <560749.rc3950362730@nixpkgs.nixlore.dev>
In-Reply-To: <560749.rc3950113943@nixpkgs.nixlore.dev>
References: <560749@nixpkgs.nixlore.dev> <560749.rc3950113943@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/560749#discussion_r3950362730
X-GitHub-Login: iynaix
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/display-managers/noctalia-greeter.nix b/nixos/modules/services/display-managers/noctalia-greeter.nix
> @@ -93,9 +93,15 @@ in
> [...]
>  
> -      services.displayManager.noctalia-greeter.settings.cursor = mkIf (cfg.cursorTheme.package != null) {
> -        theme = mkDefault cfg.cursorTheme.name;
> -        path = mkDefault "${cfg.cursorTheme.package}/share/icons";
> +      services.displayManager.noctalia-greeter.settings = {
> +        session.default = mkIf (
> +          config.services.displayManager.defaultSession != null
> +        ) config.services.displayManager.defaultSession;

I wasn't aware of the matching on the entry's Name=, I've made the requested changes.
