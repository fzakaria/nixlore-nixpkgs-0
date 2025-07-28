From: "Arcterus" <Arcterus@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: nixos/limine: install fails with initrd secrets
Date: Mon, 28 Jul 2025 01:24:09 +0000
Message-ID: <428963@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/428963
X-GitHub-Login: Arcterus
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (25.11)

### Describe the bug

Installation fails with an `IsADirectoryError` if you try to set up `limine` with initrd secrets. From what I can tell, the problem is that `os.makedirs()` is given the secrets file path, and then `copy_file()` is called with the same path.

### Steps to reproduce

1. Set up initrd secrets.
2. Try to use `limine` instead of GRUB or `systemd-boot`.

### Expected behaviour

The installation of the bootloader succeeds.

### Screenshots

_No response_

### Relevant log output
```console
Traceback (most recent call last):
  File "/nix/store/nfszvdaphw37j7b78kvflcxq6gyz7n7y-limine-install.py", line 499, in <module>
    main()
    ~~~~^^
  File "/nix/store/nfszvdaphw37j7b78kvflcxq6gyz7n7y-limine-install.py", line 488, in main
    install_bootloader()
    ~~~~~~~~~~~~~~~~~~^^
  File "/nix/store/nfszvdaphw37j7b78kvflcxq6gyz7n7y-limine-install.py", line 328, in install_bootloader
    config_file += generate_config_entry(profile, gen, isFirst)
                   ~~~~~~~~~~~~~~~~~~~~~^^^^^^^^^^^^^^^^^^^^^^^
  File "/nix/store/nfszvdaphw37j7b78kvflcxq6gyz7n7y-limine-install.py", line 184, in generate_config_entry
    entry += config_entry(depth, boot_spec, f'Default', str(time))
             ~~~~~~~~~~~~^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
  File "/nix/store/nfszvdaphw37j7b78kvflcxq6gyz7n7y-limine-install.py", line 159, in config_entry
    copy_file(initrd_secrets_path_temp, initrd_secrets_path)
    ~~~~~~~~~^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
  File "/nix/store/nfszvdaphw37j7b78kvflcxq6gyz7n7y-limine-install.py", line 221, in copy_file
    os.rename(to_path + ".tmp", to_path)
    ~~~~~~~~~^^^^^^^^^^^^^^^^^^^^^^^^^^^
IsADirectoryError: [Errno 21] Is a directory: '/boot/limine/kernels/0irv5p155jr2yc8dmjbyzl46dc1wk7hx-nixos-system-HOSTNAME-25.11.20250725.7fd36ee-secrets.tmp' -> '/boot/limine/kernels/0irv5p155jr2yc8dmjbyzl46dc1wk7hx-nixos-system-HOSTNAME-25.11.20250725.7fd36ee-secrets'
Failed to install bootloader
```
### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.15.7-cachyos, NixOS, 25.11 (Xantusia), 25.11.20250723.fc02ee7`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.28.4`
 - channels(root): `"nixos"`
 - nixpkgs: `/nix/store/8797hshpb8qqgfqnyqm8af2rd17lhrva-source`

### Notify maintainers

@johnrtitor @lzcunt @phip1611 @Prince213 @programmerlexi @surfaceflinger

---

**Note for maintainers:** Please tag this issue in your pull request description. (i.e. `Resolves #ISSUE`.)

### I assert that this issue is relevant for Nixpkgs

- [x] I assert that this is a bug and not a support request.
- [x] I assert that this is not a [duplicate of an existing issue](https://github.com/NixOS/nixpkgs/issues?q=is%3Aopen+is%3Aissue+label%3A%220.kind%3A+bug%22+label%3A%226.topic%3A+nixos%22).
- [x] I assert that I have read the [NixOS Code of Conduct](https://github.com/NixOS/.github/blob/master/CODE_OF_CONDUCT.md) and agree to abide by it.

### Is this issue important to you?

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/428963
