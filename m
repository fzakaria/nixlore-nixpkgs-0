From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] motioneye: init at 0.43.1
Date: Sun, 22 Mar 2026 22:40:21 +0000
Message-ID: <502230.rc2972208495@nixpkgs.nixlore.dev>
In-Reply-To: <502230.patch.0283946b3678@nixpkgs.nixlore.dev>
References: <502230@nixpkgs.nixlore.dev> <502230.patch.0283946b3678@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/502230#discussion_r2972208495
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/video/motioneye.nix b/nixos/modules/services/video/motioneye.nix
> @@ -0,0 +1,104 @@
> [...]
> +      "d ${cfg.settings.run_path} 0750 ${cfg.user} ${cfg.group} -"
> +      "d ${cfg.settings.log_path} 0750 ${cfg.user} ${cfg.group} -"
> +      "d ${cfg.settings.media_path} 0750 ${cfg.user} ${cfg.group} -"
> +    ];
> +
> +    environment.etc."motioneye/motioneye.conf".text = lib.concatMapStringsSep "\n" (key: ''
> +      ${key} ${lib.escapeShellArg (toString cfg.settings.${key})}
> +    '') (lib.attrNames cfg.settings);

lib.concatMapAttrsStringSep should be cleaner to use.
