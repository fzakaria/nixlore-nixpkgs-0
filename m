From: "arunoruto" <arunoruto@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/beszel: allow S.M.A.R.T monitoring
Date: Thu, 13 Nov 2025 15:07:08 +0000
Message-ID: <460730.rc2523821666@nixpkgs.nixlore.dev>
In-Reply-To: <460730.patch.a11465f820a3@nixpkgs.nixlore.dev>
References: <460730@nixpkgs.nixlore.dev> <460730.patch.a11465f820a3@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/460730#discussion_r2523821666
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

I am really not sure if we should put the use in the `wheel` group and basically give him sudo access. This should be done differently.

When `go` gets updated past `1.25.3`, I will do some testing on my devices.
