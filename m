From: "numinit" <numinit@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/sshd: add enableRecommendedAlgorithms option
Date: Sun, 12 Apr 2026 07:22:11 +0000
Message-ID: <471330.r4094750910@nixpkgs.nixlore.dev>
In-Reply-To: <471330@nixpkgs.nixlore.dev>
References: <471330@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/471330#pullrequestreview-4094750910
X-GitHub-Login: numinit
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I am getting a reproducible failure:

`nix-build -A openssh.tests.nixosTest`
```
vm-test-run-openssh> server-lazy: must succeed: echo 'ssh-ed25519 AAAAC3NzaC1lZDI1NTE5AAAAIOSsTV6/GlHs9kBCq9gk2oFugw1Fq+8tsSEGcNiuPhnF root@client' > /root/.ssh/authorized_keys
vm-test-run-openssh> server-lazy: (finished: must succeed: echo 'ssh-ed25519 AAAAC3NzaC1lZDI1NTE5AAAAIOSsTV6/GlHs9kBCq9gk2oFugw1Fq+8tsSEGcNiuPhnF root@client' > /root/.ssh/authorized_keys, in 0.01)
vm-test-run-openssh> client: waiting for unit network.target
vm-test-run-openssh> client: (finished: waiting for unit network.target, in 0.04 seconds)
vm-test-run-openssh> client: must succeed: ssh -o UserKnownHostsFile=/dev/null -o StrictHostKeyChecking=no server 'echo hello world' >&2
vm-test-run-openssh> client # ssh: connect to host server port 22: Network is unreachable
vm-test-run-openssh> client: output:
vm-test-run-openssh> !!! Test "manual-authkey" failed with error: "command `ssh -o UserKnownHostsFile=/dev/null -o StrictHostKeyChecking=no server 'echo hello world' >&2` failed (exit code 255)"
vm-test-run-openssh> !!! Traceback (most recent call last):
vm-test-run-openssh> !!!   File "<string>", line 37, in <module>
vm-test-run-openssh> !!!     client.succeed(
vm-test-run-openssh> !!!
vm-test-run-openssh> !!! RequestedAssertionFailed: command `ssh -o UserKnownHostsFile=/dev/null -o StrictHostKeyChecking=no server 'echo hello world' >&2` failed (exit code 255)
```
