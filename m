From: "whispersofthedawn" <whispersofthedawn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/modules/steve: init
Date: Wed, 09 Dec 2026 23:13:37 +0000
Message-ID: <594632.rc4865101819@nixpkgs.nixlore.dev>
In-Reply-To: <594632.rc4864893411@nixpkgs.nixlore.dev>
References: <594632@nixpkgs.nixlore.dev> <594632.rc4864893411@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/594632#discussion_r4865101819
X-GitHub-Login: whispersofthedawn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261209231337.7nfSx4Ape1WnaOZxwV8sFza6RAys_FW9mg6lIAK6Xhs@z>

> diff --git a/nixos/modules/services/system/steve.nix b/nixos/modules/services/system/steve.nix
> @@ -0,0 +1,179 @@
> [...]
> +
> +      (lib.mkIf cfg.enableAutomaticSandboxPathSetup {
> +        nix.settings.sandbox-paths = [ cfg.device ];
> +      })
> +
> +      (lib.mkIf cfg.enableAutomaticJobserverAdvertisement {
> +        # As soon as this gets passed, `stdenv/setup.sh` and co. will stop passing -j, see `inJobserver` function.
> +        nix.envVars.MAKEFLAGS = lib.mkDefault "--jobserver-auth=fifo:${cfg.device}";

sounds good. fwiw, the `nixosTests.steve-module` test you have in this branch doesn't pass either on our x86_64-linux machine (even before it gets to trying the nix probe):
```
vm-test-run-steve-module> [8.16s] subtest: the jobserver auth is exported to builds and sessions
vm-test-run-steve-module> [8.16s] machine: must succeed: grep -q 'jobserver-auth=fifo:/dev/steve' /etc/set-environment || grep -rq 'jobserver-auth=fifo:/dev/steve' /etc/profile.d/
vm-test-run-steve-module> machine # [    6.955675] systemd[1]: Finished resolvconf update.
vm-test-run-steve-module> machine # [    6.957350] systemd[1]: Reached target Preparation for Network.
vm-test-run-steve-module> machine # [    6.961717] systemd[1]: Starting DHCP Client...
vm-test-run-steve-module> machine # grep: /etc/profile.d/: No such file or directory
vm-test-run-steve-module> machine # [    6.965060] systemd[1]: Starting Address configuration of eth1...
vm-test-run-steve-module> machine # [    6.968093] systemd[1]: Starting Extra networking commands....
vm-test-run-steve-module> [8.21s] machine: output:
vm-test-run-steve-module> [8.21s] !!! Test "the jobserver auth is exported to builds and sessions" failed with error: "command `grep -q 'jobserver-auth=fifo:/dev/steve' /etc/set-environment || grep -rq 'jobserver-auth=fifo:/dev/steve"
vm-test-run-steve-module> [8.22s] !!! Traceback (most recent call last):
vm-test-run-steve-module> [8.22s] !!!   File "<string>", line 8, in <module>
vm-test-run-steve-module> [8.22s] !!!     machine.succeed("grep -q 'jobserver-auth=fifo:/dev/steve' /etc/set-environment || "
vm-test-run-steve-module> [8.22s] !!!
vm-test-run-steve-module> [8.22s] !!! RequestedAssertionFailed: command `grep -q 'jobserver-auth=fifo:/dev/steve' /etc/set-environment || grep -rq 'jobserver-auth=fifo:/dev/steve' /etc/profile.d/` failed (exit code 2)
vm-test-run-steve-module> [8.22s] cleanup
vm-test-run-steve-module> [8.22s] kill QemuMachine (pid 45)
vm-test-run-steve-module> machine # qemu-system-x86_64: terminating on signal 15 from pid 45 (/nix/store/b27pfnr0b9d0xqjfasrh6nr0lwpfp4zl-python3-3.14.10/bin/python3.14)
vm-test-run-steve-module> machine # [2026-12-09T23:11:21Z INFO  virtiofsd] Client disconnected, shutting down
vm-test-run-steve-module> machine # [2026-12-09T23:11:21Z INFO  virtiofsd] Client disconnected, shutting down
vm-test-run-steve-module> machine # [2026-12-09T23:11:21Z INFO  virtiofsd] Client disconnected, shutting down
vm-test-run-steve-module> [8.37s] (finished: cleanup, in 0.15 seconds)
```
full logs: [vm-test-run-steve-module.log](https://github.com/user-attachments/files/36128682/vm-test-run-steve-module.log)

we would indeed assume some changes got missed, or something like that. but no worries.
