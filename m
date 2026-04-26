From: "symphorien" <symphorien@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nmtrust: init at 0.1.0
Date: Sun, 26 Apr 2026 19:42:52 +0000
Message-ID: <510650.c4322849026@nixpkgs.nixlore.dev>
In-Reply-To: <510650@nixpkgs.nixlore.dev>
References: <510650@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/510650#issuecomment-4322849026
X-GitHub-Login: symphorien
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

the test is failing for me:
```
vm-test-run-nmtrust> machine: must succeed: systemctl start nmtrust-apply.service
vm-test-run-nmtrust> machine # [   12.618148] systemd[1]: Starting Evaluate and apply network trust state...
vm-test-run-nmtrust> machine # [   12.672873] nmtrust[1243]: env: ‘bash’: No such file or directory
vm-test-run-nmtrust> machine # [   12.676373] systemd[1]: nmtrust-apply.service: Main process exited, code=exited, status=127/n/a
vm-test-run-nmtrust> machine # [   12.678231] systemd[1]: nmtrust-apply.service: Failed with result 'exit-code'.
vm-test-run-nmtrust> machine # [   12.680476] systemd[1]: Failed to start Evaluate and apply network trust state.
vm-test-run-nmtrust> machine # Job for nmtrust-apply.service failed because the control process exited with error code.
vm-test-run-nmtrust> machine # See "systemctl status nmtrust-apply.service" and "journalctl -xeu nmtrust-apply.service" for details.
vm-test-run-nmtrust> machine: output: 
vm-test-run-nmtrust> !!! Test "offline on boot with no connections active" failed with error: "command `systemctl start nmtrust-apply.service` failed (exit code 1)"
vm-test-run-nmtrust> !!! Traceback (most recent call last):
vm-test-run-nmtrust> !!!   File "<string>", line 15, in <module>
vm-test-run-nmtrust> !!!     apply(machine)
vm-test-run-nmtrust> !!!   File "<string>", line 6, in apply
vm-test-run-nmtrust> !!!     machine.succeed("systemctl start nmtrust-apply.service")
vm-test-run-nmtrust> !!! 
vm-test-run-nmtrust> !!! RequestedAssertionFailed: command `systemctl start nmtrust-apply.service` failed (exit code 1)
vm-test-run-nmtrust> cleanup
vm-test-run-nmtrust> kill QemuMachine (pid 10)
vm-test-run-nmtrust> qemu-system-x86_64: terminating on signal 15 from pid 6 (/nix/store/pzdalg368npikvpq4ncz2saxnz19v53k-python3-3.13.12/bin/python3.13)
vm-test-run-nmtrust> vde_switch: EOF data port: Interrupted system call
vm-test-run-nmtrust> kill vlan (pid 7)
vm-test-run-nmtrust> vde_switch: EOF on stdin, cleaning up and exiting
vm-test-run-nmtrust> vde_switch: Caught signal 15, cleaning up and exiting
vm-test-run-nmtrust> (finished: cleanup, in 0.01 seconds)
error: Cannot build '/nix/store/5x35dks93716cj29426czkxcw1m3ijzm-vm-test-run-nmtrust.drv'.
```
