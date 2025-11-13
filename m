From: "karlprieb" <karlprieb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/beszel: allow S.M.A.R.T monitoring
Date: Thu, 13 Nov 2025 17:19:27 +0000
Message-ID: <460730.rc2524307238@nixpkgs.nixlore.dev>
In-Reply-To: <460730.rc2523821666@nixpkgs.nixlore.dev>
References: <460730@nixpkgs.nixlore.dev> <460730.rc2523821666@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/460730#discussion_r2524307238
X-GitHub-Login: karlprieb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/monitoring/beszel-agent.nix b/nixos/modules/services/monitoring/beszel-agent.nix
> @@ -74,17 +75,40 @@ in
> [...]
>          SupplementaryGroups =
>            lib.optionals config.virtualisation.docker.enable [ "docker" ]
>            ++ lib.optionals (
>              config.virtualisation.podman.enable && config.virtualisation.podman.dockerSocket.enable
> -          ) [ "podman" ];
> +          ) [ "podman" ]
> +          ++ [
> +            "wheel"

is the `wheel` group is really needed to give `beszel` access to devices?
