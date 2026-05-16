From: "copilot-pull-request-reviewer" <copilot-pull-request-reviewer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gitlab-runner: improve and refactor for better understanding
Date: Sat, 16 May 2026 12:06:14 +0000
Message-ID: <520875.rc3252774701@nixpkgs.nixlore.dev>
In-Reply-To: <520875.r4303618782@nixpkgs.nixlore.dev>
References: <520875@nixpkgs.nixlore.dev> <520875.r4303618782@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/520875#discussion_r3252774701
X-GitHub-Login: copilot-pull-request-reviewer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/tests/gitlab/runner/podman-runner/scripts/prebuild.nix b/nixos/tests/gitlab/runner/podman-runner/scripts/prebuild.nix
> @@ -35,18 +36,21 @@ writeShellScriptBin "gitlab-runner-pre-build-script"
>              exit 1
>          }
>  
> -        export CI_CUSTOM_SCRATCH_DIR="$scratch_dir"
> +        export CI_CUSTODIAN_SCRATCH_DIR="$scratch_dir"

The exported variable was renamed from `CI_CUSTOM_SCRATCH_DIR` to `CI_CUSTODIAN_SCRATCH_DIR`. "Custodian" appears to be an unintended change (likely autocorrect of "custom"), and any downstream job code expecting `CI_CUSTOM_SCRATCH_DIR` will break. Please confirm the intended name and update consistently.
