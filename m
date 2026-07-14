From: "herbetom" <herbetom@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] incus-lts: 7.0.0 -> 7.0.1
Date: Tue, 14 Jul 2026 13:36:55 +0000
Message-ID: <540421.c4969776872@nixpkgs.nixlore.dev>
In-Reply-To: <540421@nixpkgs.nixlore.dev>
References: <540421@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/540421#issuecomment-4969776872
X-GitHub-Login: herbetom
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I got a bit interrupted by a failure in the NixOS Test:
```
server: must succeed: incus list lvm1
server: (finished: must succeed: incus list lvm1, in 0.04 seconds)
(finished: subtest: Verify lvm pool created and usable, in 4.34 seconds)
subtest: Verify AppArmor service is started without issue
server # [   32.194137] systemd[1]: Starting Load AppArmor policies...
server # [   32.223486] aa-teardown[1781]: /nix/store/wc9g87napqwcz4big7rx34mk51q1hvny-apparmor-utils-5.0.0/bin/aa-teardown: line 10: /nix/store/hp9y0d8s7qnw9j78rcl8m0n6grr2jcnp-apparmor-parser-5.0.0/lib/apparmor/rc.apparmor.functions: No such file or directory
server # [   32.224345] aa-teardown[1784]: /nix/store/wc9g87napqwcz4big7rx34mk51q1hvny-apparmor-utils-5.0.0/bin/aa-teardown: line 11: remove_profiles: command not found
server # [   32.277886] apparmor_parser[1789]: Cache miss: /nix/store/3si8qlr2nrnc1v1km57ish4cf9n1kdvi-bin.lxc-start
server # [   32.545154] audit: type=1400 audit(1783972503.375:5): apparmor="STATUS" operation="profile_replace" info="profile can not be replaced" error=-17 profile="unconfined" name="/usr/bin/lxc-start" pid=1789 comm="apparmor_parser"
server # [   32.288349] apparmor_parser[1789]: /nix/store/hp9y0d8s7qnw9j78rcl8m0n6grr2jcnp-apparmor-parser-5.0.0/bin/apparmor_parser: Unable to add "/usr/bin/lxc-start".  Profile already exists
server # [   32.293434] systemd[1]: apparmor.service: Main process exited, code=exited, status=239/CACHE_DIRECTORY
server # [   32.295414] systemd[1]: apparmor.service: Failed with result 'exit-code'.
server # Job for apparmor.service failed because the control process exited with error code.
server # See "systemctl status apparmor.service" and "journalctl -xeu apparmor.service" for details.
server # [   32.300167] systemd[1]: Failed to start Load AppArmor policies.
server: must succeed: systemctl --no-pager -l status apparmor.service
server: output: × apparmor.service - Load AppArmor policies
     Loaded: loaded (/etc/systemd/system/apparmor.service; enabled; preset: ignored)
     Active: failed (Result: exit-code) since Mon 2026-07-13 19:55:03 UTC; 56ms ago
 Invocation: c9e9eaa6c8144449991cf68beb28bb79
    Process: 1781 ExecStartPre=/nix/store/wc9g87napqwcz4big7rx34mk51q1hvny-apparmor-utils-5.0.0/bin/aa-teardown (code=exited, status=0/SUCCESS)
    Process: 1786 ExecStart=/nix/store/hp9y0d8s7qnw9j78rcl8m0n6grr2jcnp-apparmor-parser-5.0.0/bin/apparmor_parser --add --verbose --show-cache /nix/store/3si8qlr2nrnc1v1km57ish4cf9n1kdvi-bin.lxc-start (code=exited, status=239/CACHE_DIRECTORY)
   Main PID: 1786 (code=exited, status=239/CACHE_DIRECTORY)
         IP: 0B in, 0B out
         IO: 0B read, 0B written
   Mem peak: 2.3M
        CPU: 36ms

Jul 13 19:55:03 server systemd[1]: Starting Load AppArmor policies...
Jul 13 19:55:03 server aa-teardown[1781]: /nix/store/wc9g87napqwcz4big7rx34mk51q1hvny-apparmor-utils-5.0.0/bin/aa-teardown: line 10: /nix/store/hp9y0d8s7qnw9j78rcl8m0n6grr2jcnp-apparmor-parser-5.0.0/lib/apparmor/rc.apparmor.functions: No such file or directory
Jul 13 19:55:03 server aa-teardown[1784]: /nix/store/wc9g87napqwcz4big7rx34mk51q1hvny-apparmor-utils-5.0.0/bin/aa-teardown: line 11: remove_profiles: command not found
Jul 13 19:55:03 server apparmor_parser[1789]: Cache miss: /nix/store/3si8qlr2nrnc1v1km57ish4cf9n1kdvi-bin.lxc-start
Jul 13 19:55:03 server apparmor_parser[1789]: /nix/store/hp9y0d8s7qnw9j78rcl8m0n6grr2jcnp-apparmor-parser-5.0.0/bin/apparmor_parser: Unable to add "/usr/bin/lxc-start".  Profile already exists
Jul 13 19:55:03 server systemd[1]: apparmor.service: Main process exited, code=exited, status=239/CACHE_DIRECTORY
Jul 13 19:55:03 server systemd[1]: apparmor.service: Failed with result 'exit-code'.
Jul 13 19:55:03 server systemd[1]: Failed to start Load AppArmor policies.

!!! Test "Verify AppArmor service is started without issue" failed with error: "command `systemctl --no-pager -l status apparmor.service` failed (exit code 3)"
!!! Traceback (most recent call last):
!!!   File "<string>", line 139, in <module>
!!!     server.succeed("systemctl --no-pager -l status apparmor.service")
!!! 
!!! RequestedAssertionFailed: command `systemctl --no-pager -l status apparmor.service` failed (exit code 3)
cleanup
kill QemuMachine (pid 45)
server # qemu-system-x86_64: terminating on signal 15 from pid 39 (/nix/store/jxyrvv4gbpnp3ap5iy7wxwl1sg4x2x88-python3-3.14.6/bin/python3.14)
(finished: cleanup, in 0.18 seconds)
```
I've shown this log to @LordGrimmauld yesterday at the Nix Darmstadt Meeetup and the result of that is #541614. So that should be fixed soon.

But I've also contemplated continuing here regardless. Just hasn't happened yet :sweat_smile: I'll try to do it today.
