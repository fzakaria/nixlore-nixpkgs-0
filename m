From: "mettavi" <mettavi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: nixos/refind: Cannot change "default_selection" setting for refind
Date: Mon, 20 Oct 2025 10:28:09 +0000
Message-ID: <453812@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/453812
X-GitHub-Login: mettavi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (25.11)

### Describe the bug

Firstly, thanks a lot for adding this module, it is very helpful.

I am triple booting NixOS on an Intel T2 mac, which means that I have an entry in the refind menu for macOS as well as one for Windows.

I want to set the default OS for refind to the most recent NixOS generation, by using the `default_selection` parameter, but this is not possible. This setting is defaulting to `default_selection 2` which appears to be hard-coded in `refind-install.py`, which on my system will automatically boot into the second option on the menu, which on my system is an entry that doesn't work. There appears to be no native way to change this in the module settings.

It would be great if I could change this to `default_selection 4` or similar.





### Steps to reproduce

Set up `refind` on a system with additional OS entries in the menu, such as on a triple booted system (e.g. in my case, an Intel mac with macOS, Windows on a Bootcamp partition, and Nixos on a third partition).

Enable the refind module in `configuration.nix`:

```
  # enabling this is not recommended on T2 macs
  boot.loader.efi.canTouchEfiVariables = false;
  boot.loader.efi.efiSysMountPoint = "/boot";
  boot.loader.refind = {
    enable = true;
    efiInstallAsRemovable = true;
    extraConfig = # bash
      ''
        # remove BIOS entries on T2 mac
        scanfor internal,external,optical,manual
        # hide debug text for OS other than mac
        use_graphics_for osx,linux,windows,grub
        # prevent the use of NVRAM on T2 mac
        use_nvram false
        default_selection 4 
      '';
    maxGenerations = 10;
  };
```

Observe that the generated config file `/boot/efi/refind/refind.conf` contains the line `default_selection 2` which appears to come from this section of the `refind-install.py` file:

```
config_file += textwrap.dedent(f'''
    timeout {timeout}
    default_selection {3 if len(last_gen_boot_spec.specialisations.items()) > 0 else 2}
''')
```

The result is that the `refind` menu will automatically boot from the second item in its menu, unless it is overridden on the keyboard before the timeout expires.

![Image](https://github.com/user-attachments/assets/3a12b8e8-bde4-4554-9a06-a9440b7803a8)






### Expected behaviour

Allow the default_selection setting to be configured in the refind module

### Screenshots

_No response_

### Relevant log output

```console

```

### Additional context

_No response_

### System metadata

nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 6.12.52, NixOS, 25.11 (Xantusia), 25.11.20251015.544961d`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.31.2`
 - nixpkgs: `/nix/store/rcsmdj802sk3w9l8m0b0bvdy0jiw2wgr-source`


### Notify maintainers


@JohnRTitor 
@RossComputerGuy 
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
GitHub: https://github.com/NixOS/nixpkgs/issues/453812
