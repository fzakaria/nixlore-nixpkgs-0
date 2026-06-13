From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/forgejo-runner: init
Date: Sat, 13 Jun 2026 23:58:01 +0000
Message-ID: <529621.rc3408779007@nixpkgs.nixlore.dev>
In-Reply-To: <529621.patch.8572535e7349@nixpkgs.nixlore.dev>
References: <529621@nixpkgs.nixlore.dev> <529621.patch.8572535e7349@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/529621#discussion_r3408779007
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/continuous-integration/forgejo-runner.nix b/nixos/modules/services/continuous-integration/forgejo-runner.nix
> @@ -0,0 +1,466 @@
> [...]
> +      let
> +        mkRunnerService =
> +          name: instance:
> +          let
> +            wantsHost = instance.isHost;
> +            wantsDocker = instance.isDocker && hasDocker;
> +            wantsPodman = instance.isDocker && hasPodman;
> +          in

Kill this let scope and inline the values where needed.
