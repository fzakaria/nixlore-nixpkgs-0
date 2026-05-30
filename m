From: "Kruemmelspalter" <Kruemmelspalter@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/autokuma: init module
Date: Sat, 30 May 2026 09:58:21 +0000
Message-ID: <509610.rc3328538075@nixpkgs.nixlore.dev>
In-Reply-To: <509610.rc3295228855@nixpkgs.nixlore.dev>
References: <509610@nixpkgs.nixlore.dev> <509610.rc3295228855@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/509610#discussion_r3328538075
X-GitHub-Login: Kruemmelspalter
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/monitoring/autokuma.nix b/nixos/modules/services/monitoring/autokuma.nix
> @@ -0,0 +1,198 @@
> [...]
> +            (cfg.settings.docker.enabled && cfg.dockerAddToGroups && config.virtualisation.docker.enable)
> +            [
> +              "docker"
> +            ]
> +          ++ lib.optionals (
> +            cfg.settings.docker.enabled && cfg.dockerAddToGroups && config.virtualisation.podman.enable
> +          ) [ "podman" ];
> +        DynamicUser = true;

the group isn't dynamic so i don't really see why this wouldn't work; it works locally / in the test
