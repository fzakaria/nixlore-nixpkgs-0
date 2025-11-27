From: "copilot-pull-request-reviewer" <copilot-pull-request-reviewer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/28] docs: gitlab-runner with example & VM test (shell-runner & podman-runner)
Date: Thu, 27 Nov 2025 11:43:30 +0000
Message-ID: <441161.rc2568257135@nixpkgs.nixlore.dev>
In-Reply-To: <441161.patch.9369697ded5c@nixpkgs.nixlore.dev>
References: <441161@nixpkgs.nixlore.dev> <441161.patch.9369697ded5c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/441161#discussion_r2568257135
X-GitHub-Login: copilot-pull-request-reviewer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/tests/gitlab/runner.nix b/nixos/tests/gitlab/runner.nix
> @@ -0,0 +1,178 @@
> [...]
> +            runnerConfig = runnerConfigs.shell;
> +          })
> +        ]
> +        # Only enable the podman runner on x86_64
> +        # cause of built images.
> +        ++ (lib.optional pkgs.stdenv.buildPlatform.isx86_64 (
> +          import ./runner/podman-runner {
> +            runnerConfig = runnerConfigs.shell;

The podman runner is being configured with the shell runner's configuration (`runnerConfigs.shell`). This should be `runnerConfigs.podman` to use the correct configuration.
```suggestion
            runnerConfig = runnerConfigs.podman;
```
