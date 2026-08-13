From: "AkechiShiro" <AkechiShiro@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/ssh-tpm-agent: init
Date: Thu, 13 Aug 2026 04:45:52 +0000
Message-ID: <479909.rc3772497589@nixpkgs.nixlore.dev>
In-Reply-To: <479909.rc3752158144@nixpkgs.nixlore.dev>
References: <479909@nixpkgs.nixlore.dev> <479909.rc3752158144@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/479909#discussion_r3772497589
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

This may be better handled via assertions, I will try and come up with something to check if this variable is defined or not, and error (kinda of raise a conflict, best would be to use `mkDefault` so that someone could override the value and `mkForce` in case of conflict, if it's already set.

EDIT: However using mkDefault means there is no need for assertions, no ?
