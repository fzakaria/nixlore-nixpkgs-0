From: "AkechiShiro" <AkechiShiro@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/ssh-tpm-agent: init
Date: Thu, 13 Aug 2026 17:19:42 +0000
Message-ID: <479909.rc3777558733@nixpkgs.nixlore.dev>
In-Reply-To: <479909.rc3752158144@nixpkgs.nixlore.dev>
References: <479909@nixpkgs.nixlore.dev> <479909.rc3752158144@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/479909#discussion_r3777558733
X-GitHub-Login: AkechiShiro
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

The variable may end up being visible because it is set by the ssh-agent process, I believe when it is run : 
https://search.nixos.org/options?channel=26.05&query=startAgent&type=options

So I think we can keep this actually but I'm not sure how to use an assertion to make it better, because it needs to be a kinda of runtime assertion and not build time assert, maybe checking SSH_AUTH_SOCK => https://github.com/NixOS/nixpkgs/blob/nixos-26.05/nixos/modules/programs/ssh.nix#L401C1-L403C9
