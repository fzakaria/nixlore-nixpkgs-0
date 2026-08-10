From: "h7x4" <h7x4@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/ssh-tpm-agent: init
Date: Mon, 10 Aug 2026 18:13:06 +0000
Message-ID: <479909.rc3752158144@nixpkgs.nixlore.dev>
In-Reply-To: <479909.patch.09b7e96bfe18@nixpkgs.nixlore.dev>
References: <479909@nixpkgs.nixlore.dev> <479909.patch.09b7e96bfe18@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/479909#discussion_r3752158144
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

It is a bit unclear to me how this envvar would end up visible to systemd. Grepping for this string through nixpkgs, I cannot find anyone setting this in `environment.sessionVariables` or similar. If the intention is to ensure that this does not collide with other competing ssh agents, maybe it would be better to do so through`assertions`?
