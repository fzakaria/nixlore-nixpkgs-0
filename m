From: "adamcstephens" <adamcstephens@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/incus,incus{,-lts}: add multi-platform incus-agent support
Date: Fri, 26 Sep 2025 19:40:48 +0000
Message-ID: <446389.c3340225976@nixpkgs.nixlore.dev>
In-Reply-To: <446389@nixpkgs.nixlore.dev>
References: <446389@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/446389#issuecomment-3340225976
X-GitHub-Login: adamcstephens
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The failed test was one of the later in the VM suite and is unrelated to this change. The agent was already exercised before this failure.
```
vm-test-run-incus-lts-x86_64-linux> machine: (finished: must succeed: incus init csm --vm --empty -c security.csm=true -c security.secureboot=false, in 0.14 seconds)
vm-test-run-incus-lts-x86_64-linux> machine: must succeed: incus start csm
vm-test-run-incus-lts-x86_64-linux> machine # Error: Failed pre-start check for device "eth0": Network "incusbr0" unavailable on this server
vm-test-run-incus-lts-x86_64-linux> machine # Try `incus info --show-log csm` for more info
vm-test-run-incus-lts-x86_64-linux> machine: output:
vm-test-run-incus-lts-x86_64-linux> !!! Test "virtual-machine can launch CSM (BIOS)" failed with error: "command `incus start csm` failed (exit code 1)"
vm-test-run-incus-lts-x86_64-linux> !!! Traceback (most recent call last):
vm-test-run-incus-lts-x86_64-linux> !!!   File "<string>", line 187, in <module>
vm-test-run-incus-lts-x86_64-linux> !!!     machine.succeed("incus start csm")
vm-test-run-incus-lts-x86_64-linux> !!!
vm-test-run-incus-lts-x86_64-linux> !!! RequestedAssertionFailed: command `incus start csm` failed (exit code 1)
```
