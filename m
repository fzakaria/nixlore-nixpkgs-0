From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/selfoss: add support for configuring nginx, add nixos test
Date: Wed, 21 Oct 2026 07:22:30 +0000
Message-ID: <559239.c6310444584@nixpkgs.nixlore.dev>
In-Reply-To: <559239@nixpkgs.nixlore.dev>
References: <559239@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/559239#issuecomment-6310444584
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

In my [own config](https://github.com/jtojnar/nixfiles/blob/1d72ce4d21359df5408a1e072878693646efefaa/hosts/azazel/ogion.cz/reader/default.nix#L98-L107), I noticed that `nixos-rebuild` switch will block until `selfoss-update.service` finishes, which may take a very long time.

Do we perhaps need `restartIfChanged = false;`?

**Edit:** Looks like that might not be enough. I am getting 

```
Oct 21 09:31:55 azazel systemd[1]: selfoss-update.service: bpf-firewall: Attaching egress BPF program to cgroup /sys/fs/cgroup/system.slice/selfoss-update.service failed: Invalid argument
Oct 21 09:31:55 azazel systemd[1]: Starting selfoss-update.service...
░░ Subject: A start job for unit selfoss-update.service has begun execution
░░ Defined-By: systemd
░░ Support: https://lists.freedesktop.org/mailman/listinfo/systemd-devel
░░ 
░░ A start job for unit selfoss-update.service has begun execution.
░░ 
░░ The job identifier is 13907.
```

even though the service is not detected as changed by the activation script.

And even when it does change, it says:

```
NOT restarting the following changed units: selfoss-update.service
```

but still blocks until I run `systemctl stop selfoss-update.service`:

```
Checking switch inhibitors... done
[agenix] creating new generation in /run/agenix.d/4
stopping the following units: postfix-setup.service
activating the configuration...
mount: /run/agenix.d: fsconfig() failed: tmpfs: Turning off swap in unprivileged tmpfs mounts unsupported.
       dmesg(1) may have more information after failed mount system call.
Activation script snippet 'agenixNewGeneration' failed (32)
[agenix] decrypting secrets...
[…]
[agenix] symlinking new secrets to /run/agenix (generation 4)...
[agenix] removing old secrets (generation 3)...
[agenix] chowning...
setting up /etc...
Failed to run activate script
reloading user units for root...
restarting the following user units: nixos-activation.service
restarting sysinit-reactivation.target
reloading the following units: dbus-broker.service
restarting the following units: nix-daemon.service
starting the following units: postfix-setup.service
warning: the following units failed: selfoss-update.service

× selfoss-update.service
     Loaded: loaded (/etc/systemd/system/selfoss-update.service; enabled; preset: ignored)
     Active: failed (Result: signal) since Wed 2026-10-21 09:31:16 CEST; 280ms ago
 Invocation: fbd387025c27436eac264d28c1a36b82
TriggeredBy: ● selfoss-update.timer
    Process: 41339 ExecStart=/nix/store/dxl6b1jdjv9y8ljfv203jvjxxnyibrqc-php-with-extensions-8.4.26/bin/php /nix/store/07h50cs5ar6j9lw7qd6571kiz64ypybj-selfoss-2.20-6d69768/cliupdate.php (code=killed, signal=TERM)
   Main PID: 41339 (code=killed, signal=TERM)
         IP: 0B in, 0B out
        CPU: 2.361s

[…]
Oct 21 09:31:16 azazel systemd[1]: selfoss-update.service: Main process exited, code=killed, status=15/TERM
Oct 21 09:31:16 azazel systemd[1]: selfoss-update.service: Failed to read pids.max for control group /system.slice/selfoss-update.service, ignoring: No data available
Oct 21 09:31:16 azazel systemd[1]: selfoss-update.service: Failed with result 'signal'.
Oct 21 09:31:16 azazel systemd[1]: Stopped selfoss-update.service.
Oct 21 09:31:16 azazel systemd[1]: selfoss-update.service: Consumed 2.361s CPU time over 36.556s wall clock time.
```
