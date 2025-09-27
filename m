From: "liberodark" <liberodark@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] sssd: 2.9.7 -> 2.11.1
Date: Sat, 27 Sep 2025 07:30:52 +0000
Message-ID: <443366.c3341345042@nixpkgs.nixlore.dev>
In-Reply-To: <443366@nixpkgs.nixlore.dev>
References: <443366@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/443366#issuecomment-3341345042
X-GitHub-Login: liberodark
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Hey, sorry for the late response. This looks good. Though your [other PR](https://github.com/NixOS/nixpkgs/pull/443366) bumping SSSD seems to have broken SSSD:
>
> ```
> vm-test-run-sssd> machine # [   17.796192] sssd[929]: Exiting the SSSD. Could not restart critical service [pam].
> vm-test-run-sssd> machine # [   17.798165] sssd[932]: (2025-09-27  7:11:59): [nss] [orderly_shutdown] (0x3f7c0): SIGTERM: killing children
> vm-test-run-sssd> machine # [   17.799048] sssd[932]: (2025-09-27  7:11:59): [nss] [orderly_shutdown] (0x3f7c0): Shutting down (status = 0)
> vm-test-run-sssd> machine # [   17.799970] sssd_nss[932]: Shutting down (status = 0)
> vm-test-run-sssd> machine # [   17.804370] sssd[929]: (2025-09-27  7:11:59): [sssd] [monitor_quit] (0x3f7c0): Child [nss] exited gracefully
> vm-test-run-sssd> machine # [   17.805349] sssd[929]: (2025-09-27  7:11:59): [sssd] [monitor_quit] (0x3f7c0): Terminating [shadowutils][931]
> vm-test-run-sssd> machine # [   17.810098] sssd[931]: (2025-09-27  7:11:59): [be[shadowutils]] [orderly_shutdown] (0x3f7c0): SIGTERM: killing children
> vm-test-run-sssd> machine # [   17.811057] sssd[931]: (2025-09-27  7:11:59): [be[shadowutils]] [orderly_shutdown] (0x3f7c0): Shutting down (status = 0)
> vm-test-run-sssd> machine # [   17.812075] sssd_be[931]: Shutting down (status = 0)
> vm-test-run-sssd> machine # [   17.816095] sssd[929]: (2025-09-27  7:11:59): [sssd] [monitor_quit] (0x3f7c0): Child [shadowutils] exited gracefully
> vm-test-run-sssd> machine # [   17.817077] sssd[929]: (2025-09-27  7:11:59): [sssd] [monitor_cleanup] (0x0010): Error removing pidfile! (2 [No such file or directory])
> vm-test-run-sssd> machine # [   17.821366] systemd[1]: sssd.service: Main process exited, code=exited, status=1/FAILURE
> vm-test-run-sssd> machine # [   17.821902] systemd[1]: sssd.service: Failed with result 'exit-code'.
> vm-test-run-sssd> machine # [   17.822623] systemd[1]: Failed to start System Security Services Daemon.
> vm-test-run-sssd> machine # [   17.824141] systemd[1]: Reached target User and Group Name Lookups.
> vm-test-run-sssd> machine # [   17.826793] systemd[1]: Starting User Login Management...
> vm-test-run-sssd> machine # [   17.828287] systemd[1]: Starting Permit User Sessions...
> vm-test-run-sssd> machine # [   17.884994] systemd[1]: Finished Permit User Sessions.
> vm-test-run-sssd> machine # [   17.886613] systemd[1]: Started Getty on tty1.
> vm-test-run-sssd> machine # [   17.888185] systemd[1]: Reached target Login Prompts.
> vm-test-run-sssd> machine # [   17.893061] systemd-logind[994]: New seat seat0.
> vm-test-run-sssd> machine # [   17.894905] systemd-logind[994]: Watching system buttons on /dev/input/event2 (Power Button)
> vm-test-run-sssd> machine # [   17.896255] systemd-logind[994]: Watching system buttons on /dev/input/event3 (QEMU Virtio Keyboard)
> vm-test-run-sssd> machine # [   17.896814] systemd-logind[994]: Watching system buttons on /dev/input/event0 (AT Translated Set 2 keyboard)
> vm-test-run-sssd> machine # [   17.899921] systemd[1]: Started User Login Management.
> vm-test-run-sssd> machine # [   17.900319] systemd[1]: Reached target Multi-User System.
> vm-test-run-sssd> machine # [   17.900689] systemd[1]: Startup finished in 2.141s (kernel) + 15.758s (userspace) = 17.899s.
> vm-test-run-sssd> machine: (finished: waiting for unit multi-user.target, in 19.18 seconds)
> vm-test-run-sssd> machine: waiting for unit sssd.service
> vm-test-run-sssd> !!! Traceback (most recent call last):
> vm-test-run-sssd> !!!   File "<string>", line 3, in <module>
> vm-test-run-sssd> !!!     machine.wait_for_unit("sssd.service")
> vm-test-run-sssd> !!!
> vm-test-run-sssd> !!! RequestedAssertionFailed: unit "sssd.service" reached state "failed"
> vm-test-run-sssd> cleanup
> vm-test-run-sssd> kill machine (pid 11)
> vm-test-run-sssd> qemu-system-x86_64: terminating on signal 15 from pid 8 (/nix/store/829wb290i87wngxlh404klwxql5v18p4-python3-3.13.7/bin/python3.13)
> vm-test-run-sssd> kill vlan (pid 9)
> vm-test-run-sssd> (finished: cleanup, in 0.00 seconds)
> error: builder for '/nix/store/0b5yn3n53913qqd3xm8h72dhdy84fk4f-vm-test-run-sssd.drv' failed with exit code 1;
>        last 25 log lines:
>        > machine # [   17.824141] systemd[1]: Reached target User and Group Name Lookups.
>        > machine # [   17.826793] systemd[1]: Starting User Login Management...
>        > machine # [   17.828287] systemd[1]: Starting Permit User Sessions...
>        > machine # [   17.884994] systemd[1]: Finished Permit User Sessions.
>        > machine # [   17.886613] systemd[1]: Started Getty on tty1.
>        > machine # [   17.888185] systemd[1]: Reached target Login Prompts.
>        > machine # [   17.893061] systemd-logind[994]: New seat seat0.
>        > machine # [   17.894905] systemd-logind[994]: Watching system buttons on /dev/input/event2 (Power Button)
>        > machine # [   17.896255] systemd-logind[994]: Watching system buttons on /dev/input/event3 (QEMU Virtio Keyboard)
>        > machine # [   17.896814] systemd-logind[994]: Watching system buttons on /dev/input/event0 (AT Translated Set 2 keyboard)
>        > machine # [   17.899921] systemd[1]: Started User Login Management.
>        > machine # [   17.900319] systemd[1]: Reached target Multi-User System.
>        > machine # [   17.900689] systemd[1]: Startup finished in 2.141s (kernel) + 15.758s (userspace) = 17.899s.
>        > machine: (finished: waiting for unit multi-user.target, in 19.18 seconds)
>        > machine: waiting for unit sssd.service
>        > !!! Traceback (most recent call last):
>        > !!!   File "<string>", line 3, in <module>
>        > !!!     machine.wait_for_unit("sssd.service")
>        > !!!
>        > !!! RequestedAssertionFailed: unit "sssd.service" reached state "failed"
>        > cleanup
>        > kill machine (pid 11)
>        > qemu-system-x86_64: terminating on signal 15 from pid 8 (/nix/store/829wb290i87wngxlh404klwxql5v18p4-python3-3.13.7/bin/python3.13)
>        > kill vlan (pid 9)
>        > (finished: cleanup, in 0.00 seconds)
>        For full logs, run:
>          nix log /nix/store/0b5yn3n53913qqd3xm8h72dhdy84fk4f-vm-test-run-sssd.drv
> ```
Hi,

Im post your message here.

Best Regards
