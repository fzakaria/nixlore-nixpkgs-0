From: "copilot-pull-request-reviewer" <copilot-pull-request-reviewer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixosTests.gitlab.runner: add gitlab runner tests & docs (without IFD)
Date: Sat, 20 Dec 2025 17:35:42 +0000
Message-ID: <472761.rc2637238372@nixpkgs.nixlore.dev>
In-Reply-To: <472761.patch.1cbd52c09b24@nixpkgs.nixlore.dev>
References: <472761@nixpkgs.nixlore.dev> <472761.patch.1cbd52c09b24@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/472761#discussion_r2637238372
X-GitHub-Login: copilot-pull-request-reviewer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/tests/gitlab/runner/podman-runner/default.nix b/nixos/tests/gitlab/runner/podman-runner/default.nix
> @@ -0,0 +1,442 @@
> [...]
> +#
> +# - To run a job container use:
> +#   ```bash
> +#      podman run --rm -it
> +#      --volumes-from 'nix-daemon-container'
> +#      -v "podman-daemon-socket:/run/podman"
> +#      "local/alpine" \
> +#      bash -c "export CI_PIPkELINE_ID=123456 && gitlab-runner-prebuild-script; echo hello"

The comment says 'prebuild-script' but the actual binary name is 'gitlab-runner-pre-build-script' (with hyphens). This inconsistency could be confusing. Consider using 'gitlab-runner-pre-build-script' in the comment to match the actual binary name.
```suggestion
#      bash -c "export CI_PIPkELINE_ID=123456 && gitlab-runner-pre-build-script; echo hello"
```
