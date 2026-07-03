From: "imnotpoz" <imnotpoz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] iocaine: 2.5.1 -> 3.5.1; nixos/iocaine: init module
Date: Fri, 03 Jul 2026 00:43:01 +0000
Message-ID: <527821.rc3516799507@nixpkgs.nixlore.dev>
In-Reply-To: <527821.rc3435634365@nixpkgs.nixlore.dev>
References: <527821@nixpkgs.nixlore.dev> <527821.rc3435634365@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/527821#discussion_r3516799507
X-GitHub-Login: imnotpoz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/tests/iocaine.nix b/nixos/tests/iocaine.nix
> @@ -0,0 +1,89 @@
> [...]
> +#
> +# SPDX-License-Identifier: MIT
> +{ lib, ... }:
> +{
> +  name = "iocaine";
> +  meta.maintainers = with lib.maintainers; [ poz ];
> +
> +  nodes = {

I changed it to containers (as well as changing the names to be 10 characters long at most (due to interface names being limited to 15 characters)

I have no idea if my system is configured wrong or if the tests just don't work with containers, but this is what I'm getting currently:
```
default # [ 1253.982517] default dbus-broker-launch[305]: NSS returned no entry for 'systemd-timesync'
default # [ 1253.982517] default dbus-broker-launch[305]: Invalid user-name in /nix/store/y5f9jffg724riqpq240a1czj4c2gkgzg-system-path/share/dbus-1/system.d/org.freedesktop.timesync1.conf +16: user="systemd-timesync"
default # [ 1253.986400] default systemd[1]: Started D-Bus System Message Bus.
default # [ 1253.998350] default dbus-broker-launch[305]: Ready
default # [ 1253.998956] default systemd[1]: Startup finished in 2.074s.
default: (finished: waiting for unit iocaine.service, in 3.16 seconds)
default: must fail: curl -s --show-error --fail http://127.0.0.1:42069/random-path/yes/
curl: (22) The requested URL returned error: 421
default: (finished: must fail: curl -s --show-error --fail http://127.0.0.1:42069/random-path/yes/, in 0.06 seconds)
default: must fail: curl -s --show-error --fail http://127.0.0.1:42069/ -A 'Googlebot'
curl: (22) The requested URL returned error: 421
default: (finished: must fail: curl -s --show-error --fail http://127.0.0.1:42069/ -A 'Googlebot', in 0.01 seconds)
default: must succeed: curl -s --show-error --fail http://127.0.0.1:42069/a/path/very/deep/into/the/forest/ -A 'Perplexity'
default: (finished: must succeed: curl -s --show-error --fail http://127.0.0.1:42069/a/path/very/deep/into/the/forest/ -A 'Perplexity', in 0.01 seconds)
default: must fail: curl -s --show-error --fail http://127.0.0.1:42042/metrics
curl: (7) Failed to connect to 127.0.0.1 port 42042 after 0 ms: Could not connect to server
default: (finished: must fail: curl -s --show-error --fail http://127.0.0.1:42042/metrics, in 0.01 seconds)
kdl: waiting for unit iocaine.service
kdl: (finished: waiting for unit iocaine.service, in 0.04 seconds)
kdl: must fail: curl -s --show-error --fail http://127.0.0.1:42069/random-path/yes/
curl: (22) The requested URL returned error: 421
kdl: (finished: must fail: curl -s --show-error --fail http://127.0.0.1:42069/random-path/yes/, in 0.01 seconds)
kdl: must fail: curl -s --show-error --fail http://127.0.0.1:42069/ -A 'Googlebot'
curl: (22) The requested URL returned error: 421
kdl: (finished: must fail: curl -s --show-error --fail http://127.0.0.1:42069/ -A 'Googlebot', in 0.01 seconds)
kdl: must succeed: curl -s --show-error --fail http://127.0.0.1:42069/a/path/very/deep/into/the/forest/ -A 'Perplexity'
kdl: (finished: must succeed: curl -s --show-error --fail http://127.0.0.1:42069/a/path/very/deep/into/the/forest/ -A 'Perplexity', in 0.01 seconds)
kdl: must fail: curl -s --show-error --fail http://127.0.0.1:42042/metrics
curl: (7) Failed to connect to 127.0.0.1 port 42042 after 0 ms: Could not connect to server
kdl: (finished: must fail: curl -s --show-error --fail http://127.0.0.1:42042/metrics, in 0.01 seconds)
rev_proxy: waiting for unit iocaine.service
!!! Traceback (most recent call last):
!!!   File "/nix/store/8xw0b07fyi5a15xf8w1r26j8ldjh46vn-nixos-test-driver-1.1/lib/python3.13/site-packages/test_driver/driver.py", line 392, in test_script
!!!     exec(self.tests, symbols, None)
!!!     ~~~~^^^^^^^^^^^^^^^^^^^^^^^^^^^
!!!   File "<string>", line 15, in <module>
!!!   File "/nix/store/8xw0b07fyi5a15xf8w1r26j8ldjh46vn-nixos-test-driver-1.1/lib/python3.13/site-packages/test_driver/machine/__init__.py", line 360, in wait_for_unit
!!!     retry(check_active, timeout)
!!!     ~~~~~^^^^^^^^^^^^^^^^^^^^^^^
!!!   File "/nix/store/8xw0b07fyi5a15xf8w1r26j8ldjh46vn-nixos-test-driver-1.1/lib/python3.13/site-packages/test_driver/machine/__init__.py", line 110, in retry
!!!     if fn(False):
!!!        ~~^^^^^^^
!!!   File "/nix/store/8xw0b07fyi5a15xf8w1r26j8ldjh46vn-nixos-test-driver-1.1/lib/python3.13/site-packages/test_driver/machine/__init__.py", line 341, in check_active
!!!     state = self.get_unit_property(unit, "ActiveState", user)
!!!   File "/nix/store/8xw0b07fyi5a15xf8w1r26j8ldjh46vn-nixos-test-driver-1.1/lib/python3.13/site-packages/test_driver/machine/__init__.py", line 396, in get_unit_property
!!!     status, lines = self.systemctl(
!!!                     ~~~~~~~~~~~~~~^
!!!         f'--no-pager show "{unit}" --property="{property}"',
!!!         ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
!!!         user,
!!!         ^^^^^
!!!     )
!!!     ^
!!!   File "/nix/store/8xw0b07fyi5a15xf8w1r26j8ldjh46vn-nixos-test-driver-1.1/lib/python3.13/site-packages/test_driver/machine/__init__.py", line 329, in systemctl
!!!     return self.execute(f"systemctl {q}")
!!!            ~~~~~~~~~~~~^^^^^^^^^^^^^^^^^^
!!!   File "/nix/store/8xw0b07fyi5a15xf8w1r26j8ldjh46vn-nixos-test-driver-1.1/lib/python3.13/site-packages/test_driver/machine/__init__.py", line 623, in execute
!!!     return self._execute(
!!!            ~~~~~~~~~~~~~^
!!!         command=command,
!!!         ^^^^^^^^^^^^^^^^
!!!     ...<2 lines>...
!!!         timeout=timeout,
!!!         ^^^^^^^^^^^^^^^^
!!!     )
!!!     ^
!!!   File "/nix/store/8xw0b07fyi5a15xf8w1r26j8ldjh46vn-nixos-test-driver-1.1/lib/python3.13/site-packages/test_driver/machine/__init__.py", line 1584, in _execute
!!!     container_pid = self.get_systemd_process
!!!                     ^^^^^^^^^^^^^^^^^^^^^^^^
!!!   File "/nix/store/smwd56pl54f0pcjdspgh5vnf20c8xwsc-python3-3.13.13/lib/python3.13/functools.py", line 1025, in __get__
!!!     val = self.func(instance)
!!!   File "/nix/store/8xw0b07fyi5a15xf8w1r26j8ldjh46vn-nixos-test-driver-1.1/lib/python3.13/site-packages/test_driver/machine/__init__.py", line 1552, in get_systemd_process
!!!     raise MachineError("systemd-nspawn process exited unexpectedly")
!!! test_driver.errors.MachineError: systemd-nspawn process exited unexpectedly
cleanup
kill NspawnMachine (pid 20)
Container default terminated by signal KILL.
kill NspawnMachine (pid 21)
Container kdl terminated by signal KILL.
kill NspawnMachine (pid 22)
(finished: cleanup, in 0.28 seconds)
```
and this is my nix config:
```nix
nix = {
  enable = false;
  settings = {
    # nixos tests with containers
    extra-system-features = [ "uid-range" ];
    auto-allocate-uids = true;

    experimental-features = [
      "flakes"
      "nix-command"
      "pipe-operators"
      "ca-derivations"
      # nixos tests with containers
      "auto-allocate-uids"
      "cgroups"
    ];
    trusted-users = [
      "root"
      config.poz.other.system.username
    ];
    auto-optimise-store = true;
    keep-outputs = true;
    keep-derivations = true;
    use-xdg-base-directories = true;
    connect-timeout = 5;
    fallback = true;
    warn-dirty = false;
  };
};

```
I'd love to get some help with this one, if it just doesn't work I'll revert back to their original names and from containers to nodes
