From: "copilot-pull-request-reviewer" <copilot-pull-request-reviewer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixosTests.gitlab.runner: correct `aarch` test disabling/enabling
Date: Fri, 26 Dec 2025 14:47:57 +0000
Message-ID: <474345.rc2648333871@nixpkgs.nixlore.dev>
In-Reply-To: <474345.patch.14963ac6abee@nixpkgs.nixlore.dev>
References: <474345@nixpkgs.nixlore.dev> <474345.patch.14963ac6abee@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/474345#discussion_r2648333871
X-GitHub-Login: copilot-pull-request-reviewer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/tests/gitlab/runner.nix b/nixos/tests/gitlab/runner.nix
> @@ -169,10 +170,17 @@ in
> [...]
> -      test_register_runner(name="podman", tokenFile="${runnerConfigs.podman.tokenFile}")
> +
> +      # Register all runners which are enabled.
> +      for name, tokenFile, enabled in [
> +          ("shell", "${runnerConfigs.shell.tokenFile}", "${lib.boolToString runnerConfigs.shell.enabled}"),
> +          ("podman", "${runnerConfigs.podman.tokenFile}", "${lib.boolToString runnerConfigs.podman.enabled}")]:
> +        if enabled == "true":
> +          test_register_runner(name=name, tokenFile=tokenFile)

The tokenFile parameter is being passed as an empty string instead of the actual tokenFile variable. This will cause the test_register_runner function to fail because it won't be able to write the runner token to the correct location. The tokenFile variable should be passed instead of an empty string.
