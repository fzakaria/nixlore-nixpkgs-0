From: "AkechiShiro" <AkechiShiro@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/ssh-tpm-agent: init
Date: Thu, 13 Aug 2026 03:43:33 +0000
Message-ID: <479909.rc3772227724@nixpkgs.nixlore.dev>
In-Reply-To: <479909.rc3752035192@nixpkgs.nixlore.dev>
References: <479909@nixpkgs.nixlore.dev> <479909.rc3752035192@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/479909#discussion_r3772227724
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

Yes you are right this is possible but I'm just thinking I should import a private/public key, do I also push those keys into the folder of test or embed them raw into the test file as variables ? 

Then I see it like that : 
1. Import the key public/private key pair into a swtpm
2. Configure openssh for the test user as an authorizedKeys
3. ssh into localhost

Is this what you were thinking about ? Or just simply calling ssh localhost to check that the ssh-tpm-agent is being used in the verbose logs ?
