From: "h7x4" <h7x4@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/ssh-tpm-agent: init
Date: Thu, 13 Aug 2026 22:35:16 +0000
Message-ID: <479909.rc3779617956@nixpkgs.nixlore.dev>
In-Reply-To: <479909.rc3752158144@nixpkgs.nixlore.dev>
References: <479909@nixpkgs.nixlore.dev> <479909.rc3752158144@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/479909#discussion_r3779617956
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

> The variable may end up being visible because it is set by the ssh-agent process

I don't think any alternative ssh agent implementation is going to be able to set the environment variable outside itself and its child processes. The variable would've need to be set for the global session somehow, which might be reasonable on other distros but unless anything sets `SSH_AGENT_PID` through `environment.*Variables` or one of the various systemd environment mechanisms. For NixOS as in its current state, I don't think this option is going to have any effect.

> So I think we can keep this actually [...]

It's not going to break anything, worst case it'll just become a noop. I was just curious about the reason why it was there. I initially thought you might've added it with a specific reason in mind, but now I see it's part of the unit upstream.

> [...] I'm not sure how to use an assertion to make it better, because it needs to be a kinda of runtime assertion and not build time assert

Assuming the intention is to ensure that we only ever run a single instance of an SSH agent, I suppose the only reasonable way to use an assertion would be something like asserting the normal ssh agent is disabled. But I now also see that `services.ssh-agent-switcher` is a thing, so I'm not so sure it's a good idea anymore. Upstream docs also suggests you can have this agent configure another agent as a fallback: https://github.com/Foxboron/ssh-tpm-agent/blob/5f8786b436b3a2d67c3161aeca6fac74c6479606/man/ssh-tpm-agent.1.adoc#agent-fallback-support

> [...] maybe checking SSH_AUTH_SOCK

That could be worthwhile for the system units at least, since ssh agent forwarding seems to set this envvar for your user session. But SSH might handle this by itself just fine, not sure. Upstream doesn't set it, and I'd imagine there are enough users with agent forwarding on the other distros that someone would have hit that bug by now if it existed.
