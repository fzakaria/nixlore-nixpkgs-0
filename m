From: "h7x4" <h7x4@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/ssh-tpm-agent: init
Date: Thu, 13 Aug 2026 03:57:28 +0000
Message-ID: <479909.rc3772280106@nixpkgs.nixlore.dev>
In-Reply-To: <479909.rc3752035192@nixpkgs.nixlore.dev>
References: <479909@nixpkgs.nixlore.dev> <479909.rc3752035192@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/479909#discussion_r3772280106
X-GitHub-Login: h7x4
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/tests/ssh-tpm-agent.nix b/nixos/tests/ssh-tpm-agent.nix
> @@ -0,0 +1,38 @@
> [...]
> +      machine.succeed("ls /var/tmp/ssh-tpm-agent.sock")
> +
> +      # Test if the keys are created by the ssh-tpm-genkeys service
> +      machine.succeed("ls /etc/ssh/ssh_tpm_host_ecdsa_key.tpm")
> +      machine.succeed("ls /etc/ssh/ssh_tpm_host_ecdsa_key.pub")
> +
> +      machine.succeed("ls /etc/ssh/ssh_tpm_host_rsa_key.tpm")
> +      machine.succeed("ls /etc/ssh/ssh_tpm_host_rsa_key.pub")

Yes, importing a keypair into the tpm was what I was thinking. Such a test would reveal any permission/config issues that only affects the agent itself, and ensures we have a working base case to bisect against if anyone reports issues with a more complex setup.
