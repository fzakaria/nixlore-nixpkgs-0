From: "adamcstephens" <adamcstephens@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] nixos/forgejo.runner: initialize module
Date: Tue, 07 Apr 2026 14:22:38 +0000
Message-ID: <496325.rc3045661627@nixpkgs.nixlore.dev>
In-Reply-To: <496325.rc2943200057@nixpkgs.nixlore.dev>
References: <496325@nixpkgs.nixlore.dev> <496325.rc2943200057@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/496325#discussion_r3045661627
X-GitHub-Login: adamcstephens
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/continuous-integration/forgejo-runner.nix b/nixos/modules/services/continuous-integration/forgejo-runner.nix
> @@ -0,0 +1,299 @@
> [...]
> +
> +            environment = optionalAttrs wantsPodman {
> +              DOCKER_HOST = "unix:///run/podman/podman.sock";
> +            };
> +
> +            path = [ pkgs.coreutils ] ++ lib.optionals wantsHost instance.hostPackages;
> +
> +            serviceConfig = {

Added ExecPaths and a test case for it.
