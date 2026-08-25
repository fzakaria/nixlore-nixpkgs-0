From: "booxter" <booxter@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/3] nixos/test-driver: catch QMP disconnect while waiting
Date: Tue, 25 Aug 2026 03:54:36 +0000
Message-ID: <556301@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/556301
X-GitHub-Login: booxter
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

There's a bug in qemu driver on darwin with qemu 11.1 that ~~currently makes~~ made all
nixos tests hang. It happens because qemu exits but QMPSession doesn't detect
it; instead it spins forever until the test times out. (The fix for this is:
https://github.com/NixOS/nixpkgs/pull/555928)

Anyway, this bug above also revealed that we have a bug in the test driver too
in how it (mis)handles QMP disconnects while waiting for command result.

Instead of spinning forever while waiting for a result from QMP (that will
never arrive because qemu crashed), we should check whether the socket is EOF
(by peeking into it).

This series also includes a fix for a similar issue in event wait.

It also adds first unit tests for qmp.py, including for the newly found bugs.

Commits:
- **nixos/test-driver: add QMP unit tests**
- **nixos/test-driver: detect QMP disconnects while waiting for responses**
- **nixos/test-driver: terminate QMP event waits on timeout and disconnect**

---

How to test:

Before the changes, any NixOS test executed on darwin hangs. With it:
```
$ nix build --file . nixosTests.whisparr -L
vm-test-run-whisparr> Machine state will be reset. To keep it, pass --keep-machine-state
vm-test-run-whisparr> start all VLans
vm-test-run-whisparr> (finished: start all VLans, in 0.01 seconds)
vm-test-run-whisparr> Test will time out and terminate in 3600.0 seconds
vm-test-run-whisparr> run the VM test script
vm-test-run-whisparr> additionally exposed symbols:
vm-test-run-whisparr>     machine,
vm-test-run-whisparr>     vlan1,
vm-test-run-whisparr>     start_all, test_script, machines, machines_qemu, machines_nspawn, vlans, driver, log, os, create_machine, subtest, run_tests, join_all, retry, serial_stdout_off, serial_stdout_on, polling_condition, BaseMachine, QemuMachine, NspawnMachine, t, debug, dump_machine_ssh
vm-test-run-whisparr> machine: waiting for unit whisparr.service
vm-test-run-whisparr> machine: waiting for the VM to finish booting
vm-test-run-whisparr> machine: starting vm
vm-test-run-whisparr> cleanup
vm-test-run-whisparr> (finished: cleanup, in 0.00 seconds)
vm-test-run-whisparr> Traceback (most recent call last):
vm-test-run-whisparr>   File "/nix/store/7bv9dh3svcrl7fzhv31ziw79nbvlg6ay-nixos-test-driver-1.1/bin/.nixos-test-driver-wrapped", line 9, in <module>
vm-test-run-whisparr>     sys.exit(main())
vm-test-run-whisparr>              ~~~~^^
vm-test-run-whisparr>   File "/nix/store/7bv9dh3svcrl7fzhv31ziw79nbvlg6ay-nixos-test-driver-1.1/lib/python3.14/site-packages/test_driver/__init__.py", line 194, in main
vm-test-run-whisparr>     driver.run_tests()
vm-test-run-whisparr>     ~~~~~~~~~~~~~~~~^^
vm-test-run-whisparr>   File "/nix/store/7bv9dh3svcrl7fzhv31ziw79nbvlg6ay-nixos-test-driver-1.1/lib/python3.14/site-packages/test_driver/driver.py", line 437, in run_tests
vm-test-run-whisparr>     self.test_script()
vm-test-run-whisparr>     ~~~~~~~~~~~~~~~~^^
vm-test-run-whisparr>   File "/nix/store/7bv9dh3svcrl7fzhv31ziw79nbvlg6ay-nixos-test-driver-1.1/lib/python3.14/site-packages/test_driver/driver.py", line 395, in test_script
vm-test-run-whisparr>     exec(self.tests, symbols, None)
vm-test-run-whisparr>     ~~~~^^^^^^^^^^^^^^^^^^^^^^^^^^^
vm-test-run-whisparr>   File "<string>", line 1, in <module>
vm-test-run-whisparr>   File "/nix/store/7bv9dh3svcrl7fzhv31ziw79nbvlg6ay-nixos-test-driver-1.1/lib/python3.14/site-packages/test_driver/machine/__init__.py", line 405, in wait_for_unit
vm-test-run-whisparr>     retry(check_active, as_timedelta(timeout))
vm-test-run-whisparr>     ~~~~~^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
vm-test-run-whisparr>   File "/nix/store/7bv9dh3svcrl7fzhv31ziw79nbvlg6ay-nixos-test-driver-1.1/lib/python3.14/site-packages/test_driver/machine/__init__.py", line 141, in retry
vm-test-run-whisparr>     if fn(False):
vm-test-run-whisparr>        ~~^^^^^^^
vm-test-run-whisparr>   File "/nix/store/7bv9dh3svcrl7fzhv31ziw79nbvlg6ay-nixos-test-driver-1.1/lib/python3.14/site-packages/test_driver/machine/__init__.py", line 386, in check_active
vm-test-run-whisparr>     state = self.get_unit_property(unit, "ActiveState", user)
vm-test-run-whisparr>   File "/nix/store/7bv9dh3svcrl7fzhv31ziw79nbvlg6ay-nixos-test-driver-1.1/lib/python3.14/site-packages/test_driver/machine/__init__.py", line 441, in get_unit_property
vm-test-run-whisparr>     status, lines = self.systemctl(
vm-test-run-whisparr>                     ~~~~~~~~~~~~~~^
vm-test-run-whisparr>         f'--no-pager show "{unit}" --property="{property}"',
vm-test-run-whisparr>         ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
vm-test-run-whisparr>         user,
vm-test-run-whisparr>         ^^^^^
vm-test-run-whisparr>     )
vm-test-run-whisparr>     ^
vm-test-run-whisparr>   File "/nix/store/7bv9dh3svcrl7fzhv31ziw79nbvlg6ay-nixos-test-driver-1.1/lib/python3.14/site-packages/test_driver/machine/__init__.py", line 370, in systemctl
vm-test-run-whisparr>     return self.execute(f"systemctl {q}")
vm-test-run-whisparr>            ~~~~~~~~~~~~^^^^^^^^^^^^^^^^^^
vm-test-run-whisparr>   File "/nix/store/7bv9dh3svcrl7fzhv31ziw79nbvlg6ay-nixos-test-driver-1.1/lib/python3.14/site-packages/test_driver/machine/__init__.py", line 722, in execute
vm-test-run-whisparr>     return self._execute(
vm-test-run-whisparr>            ~~~~~~~~~~~~~^
vm-test-run-whisparr>         command=command,
vm-test-run-whisparr>         ^^^^^^^^^^^^^^^^
vm-test-run-whisparr>     ...<2 lines>...
vm-test-run-whisparr>         timeout=as_timedelta(timeout) if timeout is not None else None,
vm-test-run-whisparr>         ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
vm-test-run-whisparr>     )
vm-test-run-whisparr>     ^
vm-test-run-whisparr>   File "/nix/store/7bv9dh3svcrl7fzhv31ziw79nbvlg6ay-nixos-test-driver-1.1/lib/python3.14/site-packages/test_driver/machine/__init__.py", line 983, in _execute
vm-test-run-whisparr>     self.connect()
vm-test-run-whisparr>     ~~~~~~~~~~~~^^
vm-test-run-whisparr>   File "/nix/store/7bv9dh3svcrl7fzhv31ziw79nbvlg6ay-nixos-test-driver-1.1/lib/python3.14/site-packages/test_driver/machine/__init__.py", line 1158, in connect
vm-test-run-whisparr>     self.start()
vm-test-run-whisparr>     ~~~~~~~~~~^^
vm-test-run-whisparr>   File "/nix/store/7bv9dh3svcrl7fzhv31ziw79nbvlg6ay-nixos-test-driver-1.1/lib/python3.14/site-packages/test_driver/machine/__init__.py", line 1408, in start
vm-test-run-whisparr>     self.qmp_client = QMPSession.from_path(self.qmp_path)
vm-test-run-whisparr>                       ~~~~~~~~~~~~~~~~~~~~^^^^^^^^^^^^^^^
vm-test-run-whisparr>   File "/nix/store/7bv9dh3svcrl7fzhv31ziw79nbvlg6ay-nixos-test-driver-1.1/lib/python3.14/site-packages/test_driver/machine/qmp.py", line 53, in from_path
vm-test-run-whisparr>     return cls(sock)
vm-test-run-whisparr>   File "/nix/store/7bv9dh3svcrl7fzhv31ziw79nbvlg6ay-nixos-test-driver-1.1/lib/python3.14/site-packages/test_driver/machine/qmp.py", line 47, in __init__
vm-test-run-whisparr>     self.send("qmp_capabilities")
vm-test-run-whisparr>     ~~~~~~~~~^^^^^^^^^^^^^^^^^^^^
vm-test-run-whisparr>   File "/nix/store/7bv9dh3svcrl7fzhv31ziw79nbvlg6ay-nixos-test-driver-1.1/lib/python3.14/site-packages/test_driver/machine/qmp.py", line 127, in send
vm-test-run-whisparr>     return self._wait_for_new_result()
vm-test-run-whisparr>            ~~~~~~~~~~~~~~~~~~~~~~~~~^^
vm-test-run-whisparr>   File "/nix/store/7bv9dh3svcrl7fzhv31ziw79nbvlg6ay-nixos-test-driver-1.1/lib/python3.14/site-packages/test_driver/machine/qmp.py", line 64, in _wait_for_new_result
vm-test-run-whisparr>     self._wait_for_socket_data()
vm-test-run-whisparr>     ~~~~~~~~~~~~~~~~~~~~~~~~~~^^
vm-test-run-whisparr>   File "/nix/store/7bv9dh3svcrl7fzhv31ziw79nbvlg6ay-nixos-test-driver-1.1/lib/python3.14/site-packages/test_driver/machine/qmp.py", line 74, in _wait_for_socket_data
vm-test-run-whisparr>     raise ConnectionError("QMP connection closed while waiting for data")
vm-test-run-whisparr> ConnectionError: QMP connection closed while waiting for data
```
## Things done

- Built on platform:
  - [ ] x86_64-linux
  - [ ] aarch64-linux
  - [ ] aarch64-darwin
- Tested, as applicable:
  - [ ] [NixOS tests] in [nixos/tests].
  - [ ] [Package tests] at `passthru.tests`.
  - [ ] Tests in [lib/tests] or [pkgs/test] for functions and "core" functionality.
- [ ] Ran `nixpkgs-review` on this PR. See [nixpkgs-review usage].
- [ ] Tested basic functionality of all binary files, usually in `./result/bin/`.
- Nixpkgs Release Notes
  - [ ] Package update: when the change is major or breaking.
- NixOS Release Notes
  - [ ] Module addition: when adding a new NixOS module.
  - [ ] Module update: when the change is significant.
- [x] Fits [CONTRIBUTING.md], [pkgs/README.md], [maintainers/README.md] and other READMEs.
- [x] Follows the [automation/AI policy].

[NixOS tests]: https://nixos.org/manual/nixos/unstable/index.html#sec-nixos-tests
[Package tests]: https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md#package-tests
[nixpkgs-review usage]: https://github.com/Mic92/nixpkgs-review#usage

[CONTRIBUTING.md]: https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md
[automation/AI policy]: https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#automationai-policy
[lib/tests]: https://github.com/NixOS/nixpkgs/blob/master/lib/tests
[maintainers/README.md]: https://github.com/NixOS/nixpkgs/blob/master/maintainers/README.md
[nixos/tests]: https://github.com/NixOS/nixpkgs/blob/master/nixos/tests
[pkgs/README.md]: https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md
[pkgs/test]: https://github.com/NixOS/nixpkgs/blob/master/pkgs/test

---
GitHub: https://github.com/NixOS/nixpkgs/pull/556301
base-commit: c49ac830be95670112d871726986d5ba6c7ea2cb
