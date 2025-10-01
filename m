From: "nullcubee" <nullcubee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: nixosTests.syncthing-many-devices: Test Failing
Date: Wed, 01 Oct 2025 08:21:56 +0000
Message-ID: <447674@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/447674
X-GitHub-Login: nullcubee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (25.11)

### Describe the bug

As noted in #446197 and https://github.com/NixOS/nixpkgs/pull/436432#pullrequestreview-3157344506, the `syncthing-many-devices` test has been failing since at least 2025-07-06 in hydra: https://hydra.nixos.org/build/302090970.

On my machine, the test will run, hang for 15-20 minutes, and then fail with an assertion error.

I'm not sure if this is an issue with the tests or an issue with Syncthing or the Syncthing module.

### Steps to reproduce

1. `nix-build -A nixosTests.syncthing-many-devices`
2. Wait 15-20 minutes
3. Test fails

### Expected behaviour

Test should pass

### Screenshots

_No response_

### Relevant log output
```console
...
machine: (finished: must succeed: /nix/store/1888dh0xv7p55pfwvn0bbq4sf1r6mlvv-syncthing-add-device-to-delete.sh, in 1002.46 seconds)
Searching for a device with id LZ2CTHT-3W2M7BC-CMKDFZL-DLUQJFS-WJR73PA-NZGODWG-DZBHCHI-OXTQXAK
machine: must succeed: /nix/store/743637kym8dg1vg7hlkjqyx70gknf5hq-libxml2-2.14.3-bin/bin/xmllint --xpath 'string(//device[@id="LZ2CTHT-3W2M7BC-CMKDFZL-DLUQJFS-WJR73PA-NZGODWG-DZBHCHI-OXTQXAK"]/@id)' /var/lib/syncthing/.config/syncthing/config.xml
machine: (finished: must succeed: /nix/store/743637kym8dg1vg7hlkjqyx70gknf5hq-libxml2-2.14.3-bin/bin/xmllint --xpath 'string(//device[@id="LZ2CTHT-3W2M7BC-CMKDFZL-DLUQJFS-WJR73PA-NZGODWG-DZBHCHI-OXTQXAK"]/@id)' /var/lib/syncthing/.config/syncthing/config.xml, in 0.02 seconds)
device.id = LZ2CTHT-3W2M7BC-CMKDFZL-DLUQJFS-WJR73PA-NZGODWG-DZBHCHI-OXTQXAK

Searching for a folder with id DeleteMe
machine: must succeed: /nix/store/743637kym8dg1vg7hlkjqyx70gknf5hq-libxml2-2.14.3-bin/bin/xmllint --xpath 'string(//folder[@id="DeleteMe"]/@id)' /var/lib/syncthing/.config/syncthing/config.xml
machine: (finished: must succeed: /nix/store/743637kym8dg1vg7hlkjqyx70gknf5hq-libxml2-2.14.3-bin/bin/xmllint --xpath 'string(//folder[@id="DeleteMe"]/@id)' /var/lib/syncthing/.config/syncthing/config.xml, in 0.01 seconds)
folder.id = 

cleanup
kill machine (pid 9)
qemu-system-x86_64: terminating on signal 15 from pid 6 (/nix/store/sd81bvmch7njdpwx3lkjslixcbj5mivz-python3-3.13.4/bin/python3.13)
kill vlan (pid 7)
(finished: cleanup, in 0.01 seconds)
Traceback (most recent call last):
  File "/nix/store/3dmszr71maif866vpya82j7lsgpn9k00-nixos-test-driver-1.1/bin/.nixos-test-driver-wrapped", line 9, in <module>
    sys.exit(main())
             ~~~~^^
  File "/nix/store/3dmszr71maif866vpya82j7lsgpn9k00-nixos-test-driver-1.1/lib/python3.13/site-packages/test_driver/__init__.py", line 152, in main
    driver.run_tests()
    ~~~~~~~~~~~~~~~~^^
  File "/nix/store/3dmszr71maif866vpya82j7lsgpn9k00-nixos-test-driver-1.1/lib/python3.13/site-packages/test_driver/driver.py", line 235, in run_tests
    self.test_script()
    ~~~~~~~~~~~~~~~~^^
  File "/nix/store/3dmszr71maif866vpya82j7lsgpn9k00-nixos-test-driver-1.1/lib/python3.13/site-packages/test_driver/driver.py", line 199, in test_script
    exec(self.tests, symbols, None)
    ~~~~^^^^^^^^^^^^^^^^^^^^^^^^^^^
  File "<string>", line 157, in <module>
AssertionError
```
### Additional context

The test passes successfully on the `nixos-25.05` branch.

I created this issue to keep track of the bug with the tests as I'm going to just disable the test in #446197 so that `syncthing.tests` passes again. It was desired in https://github.com/NixOS/nixpkgs/pull/446197#issuecomment-3353043339 to not just merge another PR with `syncthing.tests` failing.

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.16.8, NixOS, 25.11 (Xantusia), 25.11.20250924.e643668`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Lix, like Nix) 2.93.3
System type: x86_64-linux
Additional system types: aarch64-linux, i686-linux
Features: gc, signed-caches
System configuration file: /etc/nix/nix.conf
User configuration files: /home/nullcube/.config/nix/nix.conf:/etc/xdg/nix/nix.conf:/home/nullcube/.local/share/flatpak/exports/etc/xdg/nix/nix.conf:/var/lib/flatpak/exports/etc/xdg/nix/nix.conf:/home/nullcube/.nix-profile/etc/xdg/nix/nix.conf:/nix/profile/etc/xdg/nix/nix.conf:/home/nullcube/.local/state/nix/profile/etc/xdg/nix/nix.conf:/etc/profiles/per-user/nullcube/etc/xdg/nix/nix.conf:/nix/var/nix/profiles/default/etc/xdg/nix/nix.conf:/run/current-system/sw/etc/xdg/nix/nix.conf
Store directory: /nix/store
State directory: /nix/var/nix
Data directory: /nix/store/23a2fc0ha64j2ygaq8b9gaqc5sb0whf7-lix-2.93.3/share`
 - nixpkgs: `/nix/store/ns30sqxb36k8jrds8z18rv96bpnwc60d-source`

### Notify maintainers

@doronbehar

---

**Note for maintainers:** Please tag this issue in your pull request description. (i.e. `Resolves #ISSUE`.)

### I assert that this issue is relevant for Nixpkgs

- [x] I assert that this is a bug and not a support request.
- [x] I assert that this is not a [duplicate of an existing issue](https://github.com/NixOS/nixpkgs/issues?q=is%3Aopen+is%3Aissue+label%3A%220.kind%3A+bug%22+-label%3A%226.topic%3A+darwin%22+-label%3A%226.topic%3A+nixos%22).
- [x] I assert that I have read the [NixOS Code of Conduct](https://github.com/NixOS/.github/blob/master/CODE_OF_CONDUCT.md) and agree to abide by it.

### Is this issue important to you?

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/447674
