From: "copilot-pull-request-reviewer" <copilot-pull-request-reviewer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixosTests.gitlab.runner: add gitlab runner tests & docs (without IFD)
Date: Sat, 20 Dec 2025 17:35:43 +0000
Message-ID: <472761.rc2637238381@nixpkgs.nixlore.dev>
In-Reply-To: <472761.patch.8fa348c4ba66@nixpkgs.nixlore.dev>
References: <472761@nixpkgs.nixlore.dev> <472761.patch.8fa348c4ba66@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/472761#discussion_r2637238381
X-GitHub-Login: copilot-pull-request-reviewer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/misc/gitlab.md b/nixos/modules/services/misc/gitlab.md
> @@ -116,6 +119,116 @@ will have to run the command as the user that you configured to run
> [...]
> +(a NixOS module for reuse) configures an advanced Gitlab runner with the following features:
> +
> +- The executor is `podman` which gives you better additional safety than
> +  `docker`. That means every job is run in a `podman` container.
> +
> +- The following container **images** are built with Nix:
> +
> +  **Container Images for Gitlab Jobs**:

Inconsistent capitalization. Uses 'Gitlab' in multiple places but should use 'GitLab' to match the official GitLab branding (with capital L).
```suggestion
configure a GitLab Runner with caching and reasonably good security practices.

::: {#ex-gitlab-runner-podman .example}

## Example: GitLab Runner with `podman` and Nix Store Caching

The [VM tested `podman-runner`](https://github.com/NixOS/nixpkgs/blob/master/nixos/modules/services/continuous-integration/gitlab-runner/runner.nix)
(a NixOS module for reuse) configures an advanced GitLab runner with the following features:

- The executor is `podman` which gives you better additional safety than
  `docker`. That means every job is run in a `podman` container.

- The following container **images** are built with Nix:

  **Container Images for GitLab Jobs**:
```
