From: "imnotpoz" <imnotpoz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/gtklock: don't write config if empty
Date: Thu, 27 Aug 2026 12:05:50 +0000
Message-ID: <556882.rc3871517708@nixpkgs.nixlore.dev>
In-Reply-To: <556882.rc3869583898@nixpkgs.nixlore.dev>
References: <556882@nixpkgs.nixlore.dev> <556882.rc3869583898@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/556882#discussion_r3871517708
X-GitHub-Login: imnotpoz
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

> Or possibly even simpler, doing `programs.gtklock.config.main.style = lib.mkIf (cfg.style != null) ...` and the same for modules.

this would result in `config = { main = {}; }` which would still produce the file, I'll do `mkMerge`
