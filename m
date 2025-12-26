From: "copilot-pull-request-reviewer" <copilot-pull-request-reviewer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixosTests.gitlab.runner: correct `aarch` test disabling/enabling
Date: Fri, 26 Dec 2025 14:47:57 +0000
Message-ID: <474345.rc2648333864@nixpkgs.nixlore.dev>
In-Reply-To: <474345.patch.14963ac6abee@nixpkgs.nixlore.dev>
References: <474345@nixpkgs.nixlore.dev> <474345.patch.14963ac6abee@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/474345#discussion_r2648333864
X-GitHub-Login: copilot-pull-request-reviewer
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

The test iterates over all runner configurations (including disabled ones) and calls test_runner_registered for each. However, on non-x86_64 platforms, the podman runner will be disabled and not registered, causing test_runner_registered to fail when trying to verify a runner that was never created. The iteration should only include enabled runners.
```suggestion
        if config["enabled"]:
          test_runner_registered(config)
```
