From: "copilot-pull-request-reviewer" <copilot-pull-request-reviewer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gitlab-runner: improve and refactor for better understanding
Date: Sat, 16 May 2026 12:06:15 +0000
Message-ID: <520875.rc3252774774@nixpkgs.nixlore.dev>
In-Reply-To: <520875.r4303618782@nixpkgs.nixlore.dev>
References: <520875@nixpkgs.nixlore.dev> <520875.r4303618782@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/520875#discussion_r3252774774
X-GitHub-Login: copilot-pull-request-reviewer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/tests/gitlab/runner/podman-runner/scripts/copy-to-nix-store.nix b/nixos/tests/gitlab/runner/podman-runner/scripts/copy-to-nix-store.nix
> @@ -0,0 +1,54 @@
> [...]
> +      set -u
> +
> +      if ! podman volume inspect "${podman-volume}"; then
> +        echo "No '${podman-volume}' volume found -> Skip copy derivation to it"
> +        exit 0
> +      fi
> +
> +      if ! podman image inspect "${image}"; then

`writeShellApplication` runs the generated script with `set -euo pipefail` by default. The `if ! podman volume inspect ...` and `if ! podman image inspect ...` checks invoke commands that exit non-zero on the "not found" path; under `set -e` combined with `errexit` semantics in some bash versions inside command substitutions, this should still be safe (negated commands disable errexit), but `podman inspect` prints noisy errors to stderr on missing objects. Consider redirecting stderr to `/dev/null` so the "Skip" / "load it" log messages are the only signal to the operator.
