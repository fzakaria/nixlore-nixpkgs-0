From: "kintrix007" <kintrix007@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/vlc: init module
Date: Thu, 20 Aug 2026 16:32:21 +0000
Message-ID: <554009.rc3823459624@nixpkgs.nixlore.dev>
In-Reply-To: <554009.rc3816992323@nixpkgs.nixlore.dev>
References: <554009@nixpkgs.nixlore.dev> <554009.rc3816992323@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/554009#discussion_r3823459624
X-GitHub-Login: kintrix007
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/programs/vlc.nix b/nixos/modules/programs/vlc.nix
> @@ -0,0 +1,62 @@
> [...]
> +      environment.systemPackages = lib.mkIf cfg.enable (
> +        [
> +          cfg.package
> +        ]
> +        ++ cfg.plugins
> +      );
> +
> +      environment.variables = lib.mkIf (cfg.enable && cfg.plugins != [ ]) {

> Would it hurt if we were to build this even if there are no plugins selected.

I don't think so, probably not. However, I think it's best to leave `VLC_PLUGIN_PATH` unset, unless there are plugins. This way `programs.vlc.enable = true` will not conflict with an already existing `environment.variables.VLC_PLUGIN_PATH = "whatever"`.

That was the rationale, at least.
