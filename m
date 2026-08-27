From: "fugidev" <fugidev@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/gtklock: don't write config if empty
Date: Thu, 27 Aug 2026 07:26:02 +0000
Message-ID: <556882.rc3869600760@nixpkgs.nixlore.dev>
In-Reply-To: <556882.rc3869583898@nixpkgs.nixlore.dev>
References: <556882@nixpkgs.nixlore.dev> <556882.rc3869583898@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/556882#discussion_r3869600760
X-GitHub-Login: fugidev
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/programs/wayland/gtklock.nix b/nixos/modules/programs/wayland/gtklock.nix
> @@ -61,15 +61,17 @@ in
>    };
>  
>    config = lib.mkIf cfg.enable {
> -    programs.gtklock.config.main = {
> +    programs.gtklock.config.main = lib.mkIf (cfg.style != null || cfg.modules != [ ]) {

Or possibly even simpler, doing `programs.gtklock.config.main.style = lib.mkIf (cfg.style != null) ...`
and the same for modules.
