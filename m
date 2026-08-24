From: "dtomvan" <dtomvan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] git-pages.services.default: init
Date: Mon, 24 Aug 2026 10:58:16 +0000
Message-ID: <554366.rc3842823843@nixpkgs.nixlore.dev>
In-Reply-To: <554366.patch.775afc1dbc04@nixpkgs.nixlore.dev>
References: <554366@nixpkgs.nixlore.dev> <554366.patch.775afc1dbc04@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/554366#discussion_r3842823843
X-GitHub-Login: dtomvan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/gi/git-pages/service.nix b/pkgs/by-name/gi/git-pages/service.nix
> @@ -0,0 +1,125 @@
> [...]
> +      "-config"
> +      configOutPath
> +    ];
> +
> +    configData."${configFile}".source = settingsFormat.generate configFile cfg.settings;
> +  }
> +  // lib.optionalAttrs (options ? systemd) {
> +    systemd.mainExecStart = config.systemd.lib.escapeSystemdExecArgs config.process.argv;

This is unnessecary: https://github.com/NixOS/nixpkgs/blob/bd9ec57806870b16256899df4f03cff5c1f8d0d3/nixos/modules/system/service/systemd/service.nix#L112
