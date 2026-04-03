From: "markuskowa" <markuskowa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] mpich: add dev and bin outputs
Date: Fri, 03 Apr 2026 11:00:21 +0000
Message-ID: <501334.c4183008009@nixpkgs.nixlore.dev>
In-Reply-To: <501334@nixpkgs.nixlore.dev>
References: <501334@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/501334#issuecomment-4183008009
X-GitHub-Login: markuskowa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> @markuskowa I added a kick-the-tires test to make sure things are working. LMK what you think.

I am not sure if this is worth the amount of code in this position. Yes, it tests if you can compile and run the minimal example, but this mainly tests if the respective executables ended up in the right output. MPICH already has tests that cover the internals sufficiently. When you switch to PMIX this test will not work, since the mpirun binary is missing.
For OpenMPI, we have an integration test with Slurm (see here: https://github.com/NixOS/nixpkgs/blob/master/nixos/tests/slurm.nix), which tests the integration with Slurm.

That said, since MPICH is not the default implementation, there is some value to this simple "compile and run still works" answer.
