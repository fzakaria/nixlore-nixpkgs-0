From: "copilot-pull-request-reviewer" <copilot-pull-request-reviewer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gitlab-runner: improve and refactor for better understanding
Date: Sat, 16 May 2026 12:06:15 +0000
Message-ID: <520875.rc3252774753@nixpkgs.nixlore.dev>
In-Reply-To: <520875.r4303618782@nixpkgs.nixlore.dev>
References: <520875@nixpkgs.nixlore.dev> <520875.r4303618782@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/520875#discussion_r3252774753
X-GitHub-Login: copilot-pull-request-reviewer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/tests/gitlab/runner/podman-runner/default.nix b/nixos/tests/gitlab/runner/podman-runner/default.nix
> @@ -113,22 +90,31 @@ let
> [...]
> +      # secret-key-files = [ config.sops.secrets.nix-store-signing-key.path ];
> +
> +      min-free = "1G"; # Triggers garbage collection.
> +      max-free = "100G"; # Stops garbage collection at 100G free space.
> +
> +      # # Reduce disk usage by discarding old derivations/outputs
> +      # keep-derivations = false;
> +      # keep-outputs = false;

`config` is added as a function argument but is no longer used in this file's body (the `sops.secrets.nix-store-signing-key` references are commented-out TODOs, and `config.virtualisation.oci-containers.containers."${name}-container".serviceName` is the only real use). That use is fine, but please verify the intent: if signing-key wiring is planned in a follow-up, leaving extensive commented-out TODO blocks (lines 102–110, 167–168, 293+) in committed code is a maintainability concern — consider removing them and tracking the work in an issue instead.
