From: "arunoruto" <arunoruto@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/beszel: allow S.M.A.R.T monitoring
Date: Thu, 13 Nov 2025 17:21:30 +0000
Message-ID: <460730.rc2524314140@nixpkgs.nixlore.dev>
In-Reply-To: <460730.rc2523821666@nixpkgs.nixlore.dev>
References: <460730@nixpkgs.nixlore.dev> <460730.rc2523821666@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/460730#discussion_r2524314140
X-GitHub-Login: arunoruto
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

I think there should be an alternative way of doing this, but I can't say anything, until I can install the newest version and test it with a local service setup.
