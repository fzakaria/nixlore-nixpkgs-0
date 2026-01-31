From: "gepbird" <gepbird@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/16] nixos/{act,gitea-actions}-runner: refactor, nixos/forgejo-runner: init
Date: Sat, 31 Jan 2026 14:29:26 +0000
Message-ID: <485596.rc2749621481@nixpkgs.nixlore.dev>
In-Reply-To: <485596.patch.5d3e1c817980@nixpkgs.nixlore.dev>
References: <485596@nixpkgs.nixlore.dev> <485596.patch.5d3e1c817980@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/485596#discussion_r2749621481
X-GitHub-Login: gepbird
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/continuous-integration/gitea-actions-runner.nix b/nixos/modules/services/continuous-integration/gitea-actions-runner.nix
> @@ -191,11 +191,11 @@ in
> [...]
>              assertion = any tokenXorTokenFile (attrValues cfg.instances);
> -            message = "Instances of gitea-actions-runner can have `token` or `tokenFile`, not both.";
> +            message = "Gitea Actions Runner instances may have either a `token` or a `tokenFile` configured, but not both simultaneously.";
>            }
>            {
>              assertion = anyWantsContainerRuntime -> hasDocker || hasPodman;
> -            message = "Label configuration on gitea-actions-runner instance requires either docker or podman.";
> +            message = "At least one of the configured Gitea Actions Runner instances require a container hypervisor, but neither Docker nor Podman are enabled.";

Grammar: require -> requires
