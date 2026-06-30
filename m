From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nixos/nginx: make nginx more configurable with new options
Date: Tue, 30 Jun 2026 21:42:26 +0000
Message-ID: <525211.rc3501998642@nixpkgs.nixlore.dev>
In-Reply-To: <525211.patch.7768c6141dac@nixpkgs.nixlore.dev>
References: <525211@nixpkgs.nixlore.dev> <525211.patch.7768c6141dac@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/525211#discussion_r3501998642
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-servers/nginx/default.nix b/nixos/modules/services/web-servers/nginx/default.nix
> @@ -163,9 +164,9 @@ let
>        ''
>          ${cfg.prependConfig}
>  
> -        pid /run/nginx/nginx.pid;
> +        pid ${cfg.pidFile};
>          error_log ${cfg.logError};
> -        daemon off;
> +        daemon ${if cfg.daemon then "on" else "off"};

I don't think this makes much sense given the systemd unit doesn't do `Type=forking`, no?
