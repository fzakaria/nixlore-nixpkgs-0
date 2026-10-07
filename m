From: "tomfitzhenry" <tomfitzhenry@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/ssh-tpm-agent: init
Date: Wed, 07 Oct 2026 06:56:15 +0000
Message-ID: <479909.rc4203968986@nixpkgs.nixlore.dev>
In-Reply-To: <479909.patch.09b7e96bfe18@nixpkgs.nixlore.dev>
References: <479909@nixpkgs.nixlore.dev> <479909.patch.09b7e96bfe18@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/479909#discussion_r4203968986
X-GitHub-Login: tomfitzhenry
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/security/ssh-tpm-agent.nix b/nixos/modules/services/security/ssh-tpm-agent.nix
> @@ -0,0 +1,164 @@
> [...]
> +                "network.target"
> +                "sshd.target"
> +              ];
> +              Requires = "ssh-tpm-agent.socket";
> +            };
> +
> +            serviceConfig = {
> +              ExecStart = "${cfg.package}/bin/ssh-tpm-agent -d -l ${cfg.hostSocket} --key-dir /etc/ssh";

This currently has `ssh-tpm-agent` run with root privileges. Ideally `ssh-tpm-agent` would run with fewer privileges (systemd sandboxing), or as a non-root user.

The non-root option might look something like:

* running as a system user, `ssh-tpm-agent-sshd` (?) that is a member of `tss`.
* having the root user copy the public keys into `/etc/ssh/ssh_tpm_host_ecdsa_key.pub`.
