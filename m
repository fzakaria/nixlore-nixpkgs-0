From: "copilot-pull-request-reviewer" <copilot-pull-request-reviewer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gitlab-runner: improve and refactor for better understanding
Date: Sat, 16 May 2026 12:06:13 +0000
Message-ID: <520875.rc3252774680@nixpkgs.nixlore.dev>
In-Reply-To: <520875.r4303618782@nixpkgs.nixlore.dev>
References: <520875@nixpkgs.nixlore.dev> <520875.r4303618782@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/520875#discussion_r3252774680
X-GitHub-Login: copilot-pull-request-reviewer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/tests/gitlab/runner/podman-runner/scripts/init.nix b/nixos/tests/gitlab/runner/podman-runner/scripts/init.nix
> @@ -0,0 +1,125 @@
> [...]
> +          return 0
> +        }
> +
> +        echo "User: '$(id)'"
> +        export USER="$(id -n -u)"
> +
> +        if [ -z "''${HOME:-}" ]; then
> +          if [ "$USER" == "root "]; then

This bash conditional has two errors: `"root "` contains a trailing space (so it will never match `$USER`), and `]` is missing a space before it (`"root "]` should be `"root" ]`). As written, this is a syntax error and the script will fail to execute when `HOME` is empty.
