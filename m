From: "copilot-pull-request-reviewer" <copilot-pull-request-reviewer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gitlab-runner: improve and refactor for better understanding
Date: Sat, 16 May 2026 12:06:15 +0000
Message-ID: <520875.rc3252774766@nixpkgs.nixlore.dev>
In-Reply-To: <520875.r4303618782@nixpkgs.nixlore.dev>
References: <520875@nixpkgs.nixlore.dev> <520875.r4303618782@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/520875#discussion_r3252774766
X-GitHub-Login: copilot-pull-request-reviewer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/tests/gitlab/runner/podman-runner/default.nix b/nixos/tests/gitlab/runner/podman-runner/default.nix
> @@ -376,34 +214,61 @@ let
> [...]
> +      // (lib.optionalAttrs (name == "nix") {
> +        volumes = [ "gitlab-runner-scratch:/scratch" ];
> +        cmd = [
> +          "chmod"
> +          "777"
> +          "/scratch"
> +        ];
> +      });

In the `cmd = [ "chmod" "777" "/scratch" ]` branch for the `nix` container, the original `cmd = [ "true" ]` is being overwritten by `//` merge — that part is fine — but the container is still defined with `dependsOn = [ "nix-daemon-container" ]` and is intended to be a one-shot "register the image" trick. The chmod will run only once at container start and uses `--volumes-from nix-daemon-container:ro`, which mounts `/nix/store` read-only; `/scratch` is provided separately via `volumes`, so this should work, but it's worth a comment in code explaining why only `nix` chmods `/scratch` (the inline TODO already asks "Can this be done better?"). Consider documenting the rationale so future readers don't remove it.
