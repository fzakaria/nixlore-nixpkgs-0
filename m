From: "ratsclub" <ratsclub@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/forgejo-runner: init
Date: Wed, 01 Jul 2026 18:20:41 +0000
Message-ID: <529621.rc3508195326@nixpkgs.nixlore.dev>
In-Reply-To: <529621.patch.8572535e7349@nixpkgs.nixlore.dev>
References: <529621@nixpkgs.nixlore.dev> <529621.patch.8572535e7349@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/529621#discussion_r3508195326
X-GitHub-Login: ratsclub
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/continuous-integration/forgejo-runner.nix b/nixos/modules/services/continuous-integration/forgejo-runner.nix
> @@ -0,0 +1,476 @@
> [...]
> +                    and nothing else.
> +
> +                 5. Rename `${options.tokenFile}' to `${options.secrets}.server.connections.default.token_url'.
> +              '')
> +            ];
> +
> +            config = {
> +              assertions = [

Do you think it makes sense to have an assertion checking if there is at least one connection? This would stop a useless service from spawning, maybe only check when the service is enabled.
