From: "copilot-pull-request-reviewer" <copilot-pull-request-reviewer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixosTests.gitlab.runner: correct `aarch` test disabling/enabling
Date: Fri, 26 Dec 2025 14:47:58 +0000
Message-ID: <474345.rc2648333879@nixpkgs.nixlore.dev>
In-Reply-To: <474345.patch.14963ac6abee@nixpkgs.nixlore.dev>
References: <474345@nixpkgs.nixlore.dev> <474345.patch.14963ac6abee@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/474345#discussion_r2648333879
X-GitHub-Login: copilot-pull-request-reviewer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/tests/gitlab/runner.nix b/nixos/tests/gitlab/runner.nix
> @@ -169,10 +170,17 @@ in
> [...]
> +      # Register all runners which are enabled.
> +      for name, tokenFile, enabled in [
> +          ("shell", "${runnerConfigs.shell.tokenFile}", "${lib.boolToString runnerConfigs.shell.enabled}"),
> +          ("podman", "${runnerConfigs.podman.tokenFile}", "${lib.boolToString runnerConfigs.podman.enabled}")]:
> +        if enabled == "true":
> +          test_register_runner(name=name, tokenFile=tokenFile)
> +
>        restart_gitlab_runner_service(runnerConfigs)

The restart_gitlab_runner_service function expects a dictionary of runner configurations, but it's being passed the runnerConfigs Nix attribute set which will be converted to a Python dictionary that includes all runners (both enabled and disabled). However, the function checks if the dictionary is empty and also checks if "podman" is in the keys. This could cause the function to wait for podman services even when the podman runner is disabled on non-x86_64 platforms. The function should only receive the enabled runner configurations.
