From: "phanirithvij" <phanirithvij@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] backrest.services.default: init
Date: Mon, 13 Jul 2026 00:54:39 +0000
Message-ID: <541020.rc3567501968@nixpkgs.nixlore.dev>
In-Reply-To: <541020.patch.a2a65e2cb197@nixpkgs.nixlore.dev>
References: <541020@nixpkgs.nixlore.dev> <541020.patch.a2a65e2cb197@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/541020#discussion_r3567501968
X-GitHub-Login: phanirithvij
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ba/backrest/service.nix b/pkgs/by-name/ba/backrest/service.nix
> @@ -0,0 +1,145 @@
> [...]
> +      "-data-dir"
> +      cfg.dataDir
> +    ]
> +    ++ lib.optionals (cfg.configPath != null) [
> +      "-config-file"
> +      cfg.configPath
> +    ]
> +    ++ cfg.extraArgs;

Could belong in `backrestWrapped`. And some of the args passed as env vars. (modular services doesn't have environment variables support yet, this module could be refactored later on when it gets implemented)
