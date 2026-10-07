From: "AkechiShiro" <AkechiShiro@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/ssh-tpm-agent: init
Date: Wed, 07 Oct 2026 09:04:27 +0000
Message-ID: <479909.rc4205041201@nixpkgs.nixlore.dev>
In-Reply-To: <479909.rc4204251191@nixpkgs.nixlore.dev>
References: <479909@nixpkgs.nixlore.dev> <479909.rc4204251191@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/479909#discussion_r4205041201
X-GitHub-Login: AkechiShiro
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/security/ssh-tpm-agent.nix b/nixos/modules/services/security/ssh-tpm-agent.nix
> @@ -0,0 +1,164 @@
> [...]
> +              Documentation = "man:ssh-agent(1) man:ssh-add(1) man:ssh(1)";
> +              Requires = "ssh-tpm-agent.socket";
> +            };
> +
> +            serviceConfig = {
> +              Environment = "SSH_AUTH_SOCK=%t/ssh-tpm-agent.sock";
> +              ExecStart =
> +                "${cfg.package}/bin/ssh-tpm-agent -d" + lib.optionalString proxy-set " -A %t/${cfg.userProxyPath}";

Your proposal for hardening seems solid, but I'm not exactly sure about creating a sidecar user for each users on the machine, we could probably create a general user for running as non root, currently I was a bit stuck on the testing part, I need to rework the current test, the goal was to test the login flow of openssh with a key managed by the `ssh-tpm-agent`
