From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/17] nixos/tests: implement X11 for nspawn; nixos/tests/firefox*: migrate to nspawn
Date: Thu, 15 Oct 2026 07:56:11 +0000
Message-ID: <543078.c6187325225@nixpkgs.nixlore.dev>
In-Reply-To: <543078@nixpkgs.nixlore.dev>
References: <543078@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/543078#issuecomment-6187325225
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Looks like I can't run this interactively as non-root?
```
❯ ./result//bin/nixos-test-driver 
Machine state will be reset. To keep it, pass --keep-machine-state
start all VLans
(finished: start all VLans, in 0.00 seconds)
additionally exposed symbols:
    machine,
    vlan1,
    start_all, test_script, machines, machines_qemu, machines_nspawn, vlans, driver, log, os, create_machine, subtest, run_tests, join_all, retry, serial_stdout_off, serial_stdout_on, polling_condition, BaseMachine, QemuMachine, NspawnMachine, t, debug, dump_machine_ssh
Python 3.14.7 (main, Aug  5 2026, 10:29:49) [GCC 16.2.0]
Type 'copyright', 'credits' or 'license' for more information
IPython 9.14.0 -- An enhanced Interactive Python. Type '?' for help.
Tip: Use `ipython --help-all | less` to view all the IPython configuration options.

In [1]: start_all()
start all VMs
machine: systemd-nspawn running (pid 2775625)
machine: Waiting for journal at /run/user/1000/vm-state-machine/var/log/journal...
machine: waiting for the X11 server
(finished: start all VMs, in 0.01 seconds)

In [2]: Traceback (most recent call last):
  File "/nix/store/p5m75mlcz24xkw5qnna3bfpn2q0wf52j-run-nspawn-1.0/bin/.run-nspawn-wrapped", line 9, in <module>
    sys.exit(main())
             ~~~~^^
  File "/nix/store/p5m75mlcz24xkw5qnna3bfpn2q0wf52j-run-nspawn-1.0/lib/python3.14/site-packages/run_nspawn/__init__.py", line 280, in main
    run(
    ~~~^acs  1/1 [F3] History [F6] Paste mode                                                                                                                     [F2] Menu - CPython 3.14.7 
        container_name=args.container_name,
        ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
    ...<5 lines>...
        cmdline=args.cmdline,
        ^^^^^^^^^^^^^^^^^^^^^
    )
    ^
  File "/nix/store/p5m75mlcz24xkw5qnna3bfpn2q0wf52j-run-nspawn-1.0/lib/python3.14/site-packages/run_nspawn/__init__.py", line 172, in run
    assert os.geteuid() == 0, (
           ^^^^^^^^^^^^^^^^^
AssertionError: systemd-nspawn requires root to work. You are 1000
machine: failed to open the VNC viewer: systemd-nspawn process exited unexpectedly
s        machine: Error: Journal directory /run/user/1000/vm-state-machine/var/log/journal never appeared.
```
