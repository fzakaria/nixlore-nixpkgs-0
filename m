From: "jpds" <jpds@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/19] Reinstate boot counting
Date: Tue, 23 Dec 2025 14:23:13 +0000
Message-ID: <447173.c3686831888@nixpkgs.nixlore.dev>
In-Reply-To: <447173@nixpkgs.nixlore.dev>
References: <447173@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/447173#issuecomment-3686831888
X-GitHub-Login: jpds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Getting this assertion running `nixosTests.systemd-boot`:
```
machine: (finished: waiting for unit multi-user.target, in 40.15 seconds)
machine: must succeed: test $(readlink -f /run/current-system) = "/nix/store/4g0wflgvpjzb8kwfn53kllqnfydrpcim-nixos-system-machine-test"
machine: output:
!!! Traceback (most recent call last):
!!!   File "<string>", line 71, in <module>
!!!     check_current_system(orig)
!!!   File "<string>", line 2, in check_current_system
!!!     machine.succeed(f'test $(readlink -f /run/current-system) = "{system_path}"')
!!!
!!! RequestedAssertionFailed: command `test $(readlink -f /run/current-system) = "/nix/store/4g0wflgvpjzb8kwfn53kllqnfydrpcim-nixos-system-machine-test"` failed (exit code 1)
cleanup
kill machine (pid 9)
qemu-system-x86_64: terminating on signal 15 from pid 6 (/nix/store/3lll9y925zz9393sa59h653xik66srjb-python3-3.13.9/bin/python3.13)
vde_switch: EOF data port: Interrupted system call
kill vlan (pid 7)
(finished: cleanup, in 0.06 seconds)
vde_switch: Caught signal 15, cleaning up and exiting
error: Cannot build '/nix/store/0nsr8isyajpa7pscp8dr0wsb0yvaqrv7-vm-test-run-systemd-boot-counting.drv'.
```
