From: "tebriel" <tebriel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/atlantis: init
Date: Sun, 11 Oct 2026 22:59:30 +0000
Message-ID: <438725.rc4243610772@nixpkgs.nixlore.dev>
In-Reply-To: <438725.patch.7fb299e9ba6d@nixpkgs.nixlore.dev>
References: <438725@nixpkgs.nixlore.dev> <438725.patch.7fb299e9ba6d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/438725#discussion_r4243610772
X-GitHub-Login: tebriel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/atlantis.nix b/nixos/modules/services/web-apps/atlantis.nix
> @@ -0,0 +1,217 @@
> [...]
> +          WorkingDirectory = cfg.dataDir;
> +          User = cfg.user;
> +          Group = cfg.group;
> +          PrivateTmp = true;
> +          RestartSec = "5s";
> +          EnvironmentFile = lib.mkIf (cfg.environmentFile != null) cfg.environmentFile;
> +          LoadCredential = lib.mapAttrsToList (name: path: "${name}:${path}") cfg.credentials;
> +          ExecStart = utils.escapeSystemdExecArgs (

why do we need `escapeSystemdExecArgs`? are we trying to escape user supplied `cfg.ExtraArgs`? Do we think that `lib.getExe` or `settingsFormat.generate` will need escaping?
