From: "AkechiShiro" <AkechiShiro@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/ssh-tpm-agent: init
Date: Fri, 14 Aug 2026 08:03:24 +0000
Message-ID: <479909.rc3782088761@nixpkgs.nixlore.dev>
In-Reply-To: <479909.rc3752158144@nixpkgs.nixlore.dev>
References: <479909@nixpkgs.nixlore.dev> <479909.rc3752158144@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/479909#discussion_r3782088761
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

So in the end, if I understood completely your point and you are right to check, this subject is a bit complex, we do not use any assertion for checking this env variable, as it could be set as a fallback agent of another ssh agent ?

Should I still remove this ConditionEnvironment check ? Or leave it be since it's in the upstream unit ?
