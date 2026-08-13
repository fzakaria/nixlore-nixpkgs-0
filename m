From: "AkechiShiro" <AkechiShiro@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/ssh-tpm-agent: init
Date: Thu, 13 Aug 2026 20:42:34 +0000
Message-ID: <479909.rc3778947570@nixpkgs.nixlore.dev>
In-Reply-To: <479909.rc3752035192@nixpkgs.nixlore.dev>
References: <479909@nixpkgs.nixlore.dev> <479909.rc3752035192@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/479909#discussion_r3778947570
X-GitHub-Login: AkechiShiro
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

This was due to a typo a missing 0 in the pin code, well this means it is working then.

Also fixed the missing library.so file
