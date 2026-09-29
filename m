From: "tebriel" <tebriel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/atlantis: init
Date: Tue, 29 Sep 2026 20:30:46 +0000
Message-ID: <438725.rc4138014071@nixpkgs.nixlore.dev>
In-Reply-To: <438725.patch.7fb299e9ba6d@nixpkgs.nixlore.dev>
References: <438725@nixpkgs.nixlore.dev> <438725.patch.7fb299e9ba6d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/438725#discussion_r4138014071
X-GitHub-Login: tebriel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/atlantis.nix b/nixos/modules/services/web-apps/atlantis.nix
> @@ -0,0 +1,211 @@
> [...]
> +          EnvironmentFile = lib.mkIf (cfg.environmentFile != null) cfg.environmentFile;
> +          LoadCredential = lib.mapAttrsToList (name: path: "${name}:${path}") cfg.credentials;
> +          ExecStart = utils.escapeSystemdExecArgs (
> +            [
> +              (lib.getExe cfg.package)
> +              "server"
> +            ]
> +            ++ lib.cli.toCommandLineGNU { explicitBool = true; } cfg.settings

why `toCommandLineGNU` instead of a yaml file? https://www.runatlantis.io/docs/server-configuration.html#config-file
