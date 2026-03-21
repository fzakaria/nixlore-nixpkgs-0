From: "mdaniels5757" <mdaniels5757@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/virtualbox-guest: Limit access to /dev/vboxuser
Date: Sat, 21 Mar 2026 15:40:12 +0000
Message-ID: <470050.c4103586010@nixpkgs.nixlore.dev>
In-Reply-To: <470050@nixpkgs.nixlore.dev>
References: <470050@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/470050#issuecomment-4103586010
X-GitHub-Login: mdaniels5757
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 470050 --additional-package nixosTests.virtualbox`
Commit: `f986e50de3af35c64e424725c1e695b77dc70426`

---
### `x86_64-linux`

  :fast_forward: 2 packages blacklisted:

- nixos-install-tools
- tests.nixos-functions.nixos-test

  :x: 2 packages failed to build:

- nixosTests.virtualbox.net-hostonlyif
- nixosTests.virtualbox.simple-gui

  :white_check_mark: 4 tests built:

- nixosTests.virtualbox.headless
- nixosTests.virtualbox.host-usb-permissions
- nixosTests.virtualbox.simple-cli
- nixosTests.virtualbox.systemd-detect-virt

---
### `aarch64-linux`

  :fast_forward: 2 packages blacklisted:

- nixos-install-tools
- tests.nixos-functions.nixos-test

---

Error logs: `x86_64-linux`

nixosTests.virtualbox.net-hostonlyif
<pre>0;&#x27; | nc -N &#x27;192.168.56.101
0;&#x27; 1234
machine # nc: getaddrinfo for host &quot;192.168.56.101
machine # 0;&quot; port 1234: Name or service not known
machine: output:
!!! Traceback (most recent call last):
!!!   File &quot;&lt;string&gt;&quot;, line 513, in &lt;module&gt;
!!!     machine.succeed(f&quot;echo &#x27;{test2_ip}&#x27; | nc -N &#x27;{test1_ip}&#x27; 1234&quot;)
!!!
!!! RequestedAssertionFailed: command `echo &#x27;192.168.56.102
!!! 0;&#x27; | nc -N &#x27;192.168.56.101
!!! 0;&#x27; 1234` failed (exit code 1)
cleanup
kill QemuMachine (pid 10)
qemu-system-x86_64: terminating on signal 15 from pid 6 (/nix/store/pzdalg368npikvpq4ncz2saxnz19v53k-python3-3.13.12/bin/python3.13)
vde_switch: EOF data port: Interrupted system call
kill vlan (pid 7)
vde_switch: EOF on stdin, cleaning up and exiting
vde_switch: Caught signal 15, cleaning up and exiting
(finished: cleanup, in 0.01 seconds)</pre>

nixosTests.virtualbox.simple-gui
<pre>kill vlan (pid 7)
vde_switch: EOF on stdin, cleaning up and exiting
vde_switch: Caught signal 15, cleaning up and exiting
(finished: cleanup, in 0.01 seconds)
Traceback (most recent call last):
  File &quot;/nix/store/5sv7y0c2msrv22yi1w6p5k0w8a63wx77-nixos-test-driver-1.1/bin/.nixos-test-driver-wrapped&quot;, line 9, in &lt;module&gt;
    sys.exit(main())
             ~~~~^^
  File &quot;/nix/store/5sv7y0c2msrv22yi1w6p5k0w8a63wx77-nixos-test-driver-1.1/lib/python3.13/site-packages/test_driver/__init__.py&quot;, line 212, in main
    driver.run_tests()
    ~~~~~~~~~~~~~~~~^^
  File &quot;/nix/store/5sv7y0c2msrv22yi1w6p5k0w8a63wx77-nixos-test-driver-1.1/lib/python3.13/site-packages/test_driver/driver.py&quot;, line 327, in run_tests
    self.test_script()
    ~~~~~~~~~~~~~~~~^^
  File &quot;/nix/store/5sv7y0c2msrv22yi1w6p5k0w8a63wx77-nixos-test-driver-1.1/lib/python3.13/site-packages/test_driver/driver.py&quot;, line 285, in test_script
    exec(self.tests, symbols, None)
    ~~~~^^^^^^^^^^^^^^^^^^^^^^^^^^^
  File &quot;&lt;string&gt;&quot;, line 511, in &lt;module&gt;
  File &quot;&lt;string&gt;&quot;, line 266, in wait_for_startup_simple
Exception: VirtualBox VM didn&#x27;t start up within 2 minutes</pre>
