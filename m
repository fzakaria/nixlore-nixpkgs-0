From: "OulipianSummer" <OulipianSummer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: nixos/drupal: passthru tests failure, settings.php isn't writeable
Date: Sun, 22 Nov 2026 21:03:10 +0000
Message-ID: <591849@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/591849
X-GitHub-Login: OulipianSummer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (26.11)

### Describe the bug

During a recent bot-based package upgrade https://github.com/NixOS/nixpkgs/pull/591677, I noticed that the tests for caddy failed.

I manually pulled the package and ran the tests myself, which I was able to reproduce.
```
[20.15s] drupal_caddy: (finished: must succeed: curl -k -L site1.local, in 1.78 seconds)
[20.15s] (finished: subtest: website returns welcome screen, in 1.78 seconds)
[20.15s] subtest: website is installable
[20.15s] drupal_caddy: must succeed: curl -k -L "site1.local/core/install.php?langcode=en&profile=standard"
drupal_caddy #   % Total    % Received % Xferd  Average Speed  Time    Time    Time   Current
drupal_caddy #                                  Dload  Upload  Total   Spent   Left   Speed
drupal_caddy #   0      0   0      0   0      0      0      0                              0  0      0   0      0   0      0      0      0                              0
drupal_caddy #   0      0   0      0   0      0      0      0                              0100  14906   0  14906   0      0  61053      0                              0100  14906   0  14906   0      0  60310      0                              0100  14906   0  14906   0      0  59624      0                              0
[20.43s] drupal_caddy: (finished: must succeed: curl -k -L "site1.local/core/install.php?langcode=en&profile=standard", in 0.28 seconds)
[20.43s] !!! Test "website is installable" failed with error: ""
[20.43s] cleanup
[20.43s] kill QemuMachine (pid 726881)
drupal_caddy # qemu-system-x86_64: terminating on signal 15 from pid 726881 (/nix/store/bya4ansy58az5133kryqp2cvrxbnz8qy-python3-3.14.10/bin/python3.14)
drupal_caddy # [2026-11-22T20:39:40Z INFO  virtiofsd] Client disconnected, shutting down
drupal_caddy # [2026-11-22T20:39:40Z INFO  virtiofsd] Client disconnected, shutting down
drupal_caddy # [2026-11-22T20:39:40Z INFO  virtiofsd] Client disconnected, shutting down
[20.58s] kill QemuMachine (pid 726882)
drupal_nginx # qemu-system-x86_64: terminating on signal 15 from pid 726882 (/nix/store/bya4ansy58az5133kryqp2cvrxbnz8qy-python3-3.14.10/bin/python3.14)
drupal_nginx # [2026-11-22T20:39:40Z INFO  virtiofsd] Client disconnected, shutting down
drupal_nginx # [2026-11-22T20:39:40Z INFO  virtiofsd] Client disconnected, shutting down
drupal_nginx # [2026-11-22T20:39:40Z INFO  virtiofsd] Client disconnected, shutting down
[20.70s] (finished: cleanup, in 0.27 seconds)
Traceback (most recent call last):
  File "/nix/store/zn7xsagccs3gh09d9gxzdb1199c62rv6-nixos-test-driver-1.1/bin/.nixos-test-driver-wrapped", line 9, in <module>
    sys.exit(main())
             ~~~~^^
  File "/nix/store/zn7xsagccs3gh09d9gxzdb1199c62rv6-nixos-test-driver-1.1/lib/python3.14/site-packages/test_driver/__init__.py", line 195, in main
    driver.run_tests()
    ~~~~~~~~~~~~~~~~^^
  File "/nix/store/zn7xsagccs3gh09d9gxzdb1199c62rv6-nixos-test-driver-1.1/lib/python3.14/site-packages/test_driver/driver.py", line 466, in run_tests
    self.test_script()
    ~~~~~~~~~~~~~~~~^^
  File "/nix/store/zn7xsagccs3gh09d9gxzdb1199c62rv6-nixos-test-driver-1.1/lib/python3.14/site-packages/test_driver/driver.py", line 424, in test_script
    exec(self.tests, symbols, None)
    ~~~~^^^^^^^^^^^^^^^^^^^^^^^^^^^
  File "<string>", line 17, in <module>
AssertionError
```
The drupal package still builds, but it may not be configured correctly to actually work.

It's possible that either something on caddy or drupal have changed that make the.

EDIT: after some testing, I've discovered that the settings.php file isn't writeable after being copied into the proper location in the state directory which makes Drupal freak out.

I'm guessing that this has existed for some time and it is only now making itself apparent.

https://github.com/user-attachments/assets/3b3cc992-3e71-4bd2-9771-b0996bf9503c

### Steps to reproduce

Run the package tests from the latest automated update.
```
nix run github:r-ryantm/nixpkgs/d27d91c7e278428eb22720a2a745c308fbca5924#nixosTests.drupal.driver
```
### Expected behaviour

Ideally, these tests should pass

### Screenshots

_No response_

### Relevant log output
```console

```
### Additional context

_No response_

### System metadata
```
this path will be fetched (0.00 MiB download, 0.00 MiB unpacked):
  /nix/store/gcjkhv4m08di6pg5gnmw1dyxwwiv64s0-nix-info
copying path '/nix/store/gcjkhv4m08di6pg5gnmw1dyxwwiv64s0-nix-info' from 'https://cache.nixos.org'...
 - system: `"x86_64-linux"`
 - host os: `Linux 6.18.60, NixOS, 26.11 (Zokor), 26.11.20261101.0bb2eed`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Lix, like Nix) 2.95.4
System type: x86_64-linux
Additional system types: i686-linux, x86_64-v1-linux, x86_64-v2-linux, x86_64-v3-linux, x86_64-v4-linux
Features: gc, signed-caches
System configuration file: /etc/nix/nix.conf
User configuration files: /home/abenbow/.config/nix/nix.conf:/etc/xdg/nix/nix.conf:/home/abenbow/.local/share/flatpak/exports/etc/xdg/nix/nix.conf:/var/lib/flatpak/exports/etc/xdg/nix/nix.conf:/home/abenbow/.nix-profile/etc/xdg/nix/nix.conf:/nix/profile/etc/xdg/nix/nix.conf:/home/abenbow/.local/state/nix/profile/etc/xdg/nix/nix.conf:/etc/profiles/per-user/abenbow/etc/xdg/nix/nix.conf:/nix/var/nix/profiles/default/etc/xdg/nix/nix.conf:/run/current-system/sw/etc/xdg/nix/nix.conf
Store directory: /nix/store
State directory: /nix/var/nix
Data directory: /nix/store/ly75bn9mz0sbg20wxknj094b7709fq5p-lix-2.95.4/share`
 - channels(root): `"nixos, nixpkgs"`
 - nixpkgs: `/home/abenbow/.nix-defexpr/channels/nixpkgs`
```
### Notify maintainers

@OulipianSummer

---

**Note for maintainers:** Please tag this issue in your pull request description. (i.e. `Resolves #ISSUE`.)

### I assert that this issue is relevant for Nixpkgs

- [x] I assert that this is a bug and not a support request.
- [x] I assert that this is not a [duplicate of an existing issue](https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+label%3A%220.kind%3A+bug%22+label%3A%226.topic%3A+nixos%22).
- [x] I assert that I have read the [NixOS Code of Conduct](https://github.com/NixOS/.github/blob/master/CODE_OF_CONDUCT.md) and agree to abide by it.
- [x] I assert that I have read the [automation/AI policy](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#automationai-policy) and that this issue report complies with it.

### Is this issue important to you?

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/591849
