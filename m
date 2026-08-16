From: "h7x4" <h7x4@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/ssh-tpm-agent: init
Date: Sun, 16 Aug 2026 02:35:42 +0000
Message-ID: <479909.rc3790771081@nixpkgs.nixlore.dev>
In-Reply-To: <479909.rc3752158144@nixpkgs.nixlore.dev>
References: <479909@nixpkgs.nixlore.dev> <479909.rc3752158144@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/479909#discussion_r3790771081
X-GitHub-Login: h7x4
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/security/ssh-tpm-agent.nix b/nixos/modules/services/security/ssh-tpm-agent.nix
> @@ -0,0 +1,164 @@
> [...]
> +              ExecStart = "${cfg.package}/bin/ssh-tpm-keygen -A";
> +              RemainAfterExit = "yes";
> +            };
> +          };
> +
> +          ssh-tpm-agent = {
> +            unitConfig = {
> +              ConditionEnvironment = "!SSH_AGENT_PID";

Sorry, I'm probably rambling a bit. I think it's a noop, doesn't hurt to have, but it also looks a bit like it's intentional when manually adding it to the service and could be confusing to anyone looking at it in the future.

Maybe it would be best resolved by installing the upstream units to `$out/lib/systemd/system/` in the package and then adding the package to `systemd.packages` instead? That would make it more obvious that the setting comes from the upstream unit, as well as reducing the amount of code in the module.

Let's ignore the `SSH_AUTH_SOCK` stuff for now, can think about again it if someone ever reports a problem with ssh choosing the wrong agent :)
