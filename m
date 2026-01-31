From: "SigmaSquadron" <SigmaSquadron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/16] nixos/{act,gitea-actions}-runner: refactor, nixos/forgejo-runner: init
Date: Sat, 31 Jan 2026 12:30:33 +0000
Message-ID: <485596.rc2749504833@nixpkgs.nixlore.dev>
In-Reply-To: <485596.patch.bca1eec39b35@nixpkgs.nixlore.dev>
References: <485596@nixpkgs.nixlore.dev> <485596.patch.bca1eec39b35@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/485596#discussion_r2749504833
X-GitHub-Login: SigmaSquadron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/tests/forgejo.nix b/nixos/tests/forgejo.nix
> @@ -222,8 +219,8 @@ let
>                    "su -l forgejo -c 'GITEA_WORK_DIR=/var/lib/forgejo forgejo actions generate-runner-token' | sed 's/^/TOKEN=/' | tee /var/lib/forgejo/runner_token"
>                )
>                server.succeed("${serverSystem}/specialisation/runner/bin/switch-to-configuration test")
> -              server.wait_for_unit("gitea-runner-test.service")
> -              server.succeed("journalctl -o cat -u gitea-runner-test.service | grep -q 'Runner registered successfully'")
> +              server.wait_for_unit("forgejo-runner-test.service")

Fails here.

`RequestedAssertionFailed: unit "forgejo-runner-test.service" is inactive and there are no pending jobs`
