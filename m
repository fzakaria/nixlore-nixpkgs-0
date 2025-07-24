From: "OPNA2608" <OPNA2608@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/peertube-runner: init module
Date: Thu, 24 Jul 2025 11:26:12 +0000
Message-ID: <427007.rc2228241331@nixpkgs.nixlore.dev>
In-Reply-To: <427007.patch.f200c10c8a1d@nixpkgs.nixlore.dev>
References: <427007@nixpkgs.nixlore.dev> <427007.patch.f200c10c8a1d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/427007#discussion_r2228241331
X-GitHub-Login: OPNA2608
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/peertube-runner.nix b/nixos/modules/services/web-apps/peertube-runner.nix
> @@ -0,0 +1,246 @@
> [...]
> +          '') cfg.instancesToRegister}
> +        ''}
> +
> +        # Don't allow changes that won't persist.
> +        chmod 440 $config_file
> +
> +        systemd-notify --ready
> +        exec ${cfg.package}/bin/peertube-runner server ${

Same as above. (iunno if worth it)
```suggestion
        exec ${lib.getExe' cfg.package "peertube-runner"} server ${
```
