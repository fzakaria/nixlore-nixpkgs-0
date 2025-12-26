From: "gabyx" <gabyx@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixosTests.gitlab.runner: correct `aarch` test disabling/enabling
Date: Fri, 26 Dec 2025 14:54:29 +0000
Message-ID: <474345.rc2648340411@nixpkgs.nixlore.dev>
In-Reply-To: <474345.rc2648333864@nixpkgs.nixlore.dev>
References: <474345@nixpkgs.nixlore.dev> <474345.rc2648333864@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/474345#discussion_r2648340411
X-GitHub-Login: gabyx
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/tests/gitlab/runner.nix b/nixos/tests/gitlab/runner.nix
> @@ -169,10 +170,17 @@ in
> [...]
> +          test_register_runner(name=name, tokenFile=tokenFile)
> +
>        restart_gitlab_runner_service(runnerConfigs)
> -      test_runner_registered(runnerConfigs["shell"])
> -      test_runner_registered(runnerConfigs["podman"])
> +
> +      for config in runnerConfigs.values():
> +        test_runner_registered(config)

not an issue due to the sets only be filled which the ones registred
