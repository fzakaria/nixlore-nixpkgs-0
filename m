From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] go-csp-collector: init at 0.0.16-unstable-2025-10-10
Date: Sun, 26 Oct 2025 21:23:15 +0000
Message-ID: <455610.rc2464116921@nixpkgs.nixlore.dev>
In-Reply-To: <455610.rc2463902188@nixpkgs.nixlore.dev>
References: <455610@nixpkgs.nixlore.dev> <455610.rc2463902188@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/455610#discussion_r2464116921
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/monitoring/go-csp-collector.nix b/nixos/modules/services/monitoring/go-csp-collector.nix
> @@ -0,0 +1,140 @@
> [...]
> +      after = [ "network.target" ];
> +
> +      serviceConfig = {
> +        ExecStart = "${getExe cfg.package} ${settingsToArgs cfg.settings}";
> +        Restart = "always";
> +        RestartSec = 5;
> +        DynamicUser = true;
> +        PrivateDevices = true;

Why don't we use the upstream service file by installing it into the correct path and adding the package to systemd.packages?
