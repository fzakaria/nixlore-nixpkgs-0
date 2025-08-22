From: "GrimmTheShrimp" <GrimmTheShrimp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/logind: migrate to settings option
Date: Fri, 22 Aug 2025 07:05:39 +0000
Message-ID: <435407.rc2292898372@nixpkgs.nixlore.dev>
In-Reply-To: <435407.patch.89526e117150@nixpkgs.nixlore.dev>
References: <435407@nixpkgs.nixlore.dev> <435407.patch.89526e117150@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/435407#discussion_r2292898372
X-GitHub-Login: GrimmTheShrimp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/system/boot/systemd/logind.nix b/nixos/modules/system/boot/systemd/logind.nix
> @@ -6,166 +6,58 @@
> [...]
> -    "hibernate"
> -    "hybrid-sleep"
> -    "suspend-then-hibernate"
> -    "sleep"
> -    "lock"
> -  ];
> +  settingsFormat = pkgs.formats.ini { };
> +  configFile = settingsFormat.generate "logind.conf" config.services.logind.settings;

systemd config files follow the unit syntax, which means you can't use the ini writer. Otherwise you'll risk the ini writer doing bogus things on writing a config which is perfectly fine for systemd (but not actually ini). This is why you should use `utils.systemdUtils.lib.attrsToSection` instead.
