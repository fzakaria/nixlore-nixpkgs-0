From: "nullcubee" <nullcubee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nixos/pelican-panel: init, nixos/tests/pelican-panel: init, nixos/pelican-wings: init, pelican-panel: init at 1.0.0-rc.2, pelican-wings: init at 1.0.0-rc.1
Date: Sat, 15 Aug 2026 08:53:50 +0000
Message-ID: <524420.rc3789001682@nixpkgs.nixlore.dev>
In-Reply-To: <524420.patch.7b660327a8df@nixpkgs.nixlore.dev>
References: <524420@nixpkgs.nixlore.dev> <524420.patch.7b660327a8df@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/524420#discussion_r3789001682
X-GitHub-Login: nullcubee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/misc/pelican-wings.nix b/nixos/modules/services/misc/pelican-wings.nix
> @@ -0,0 +1,125 @@
> [...]
> +            yq eval-all 'select(fileIndex == 0) * select(fileIndex == 1)' \
> +              ${storeConfig} ${cfg.secretEnvironmentFile} > /etc/pelican/config.yml
> +          '';
> +          ExecStart = "${getExe cfg.package} --config /etc/pelican/config.yml";
> +          Restart = "on-failure";
> +          RestartSec = "5s";
> +          StartLimitIntervalSec = 180;
> +          StartLimitBurst = 30;

`StartLimitIntervalSec` and `StartLimitBurst` should be under `unitConfig`
