From: "fabiancholewinski1234" <fabiancholewinski1234@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: nixos/modules/system/boot/systemd/initrd.nix: Document environment of systemd services in stage1
Date: Tue, 28 Apr 2026 17:25:22 +0000
Message-ID: <514480@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/514480
X-GitHub-Login: fabiancholewinski1234
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Stable (25.11)
- Unstable (26.05)

### Describe the bug

Document what the default environment of scripts of systemd services is in the initrd, i.e. stage 1 with systemd.

```nix
boot.initrd.systemd.services."foo" = {
  # ...
  script = ''
    printf "What will work here?\n"
  '';
};
```

In particular:
- What shell is used? ("POSIX", bash, dash, busybox, ...)
- What tools are guaranteed to be included and from which package/flavour, e.g. `sort` from coreutils understands different arguments than `sort` from busybox; a lot of tools have GNU extensions, etc.

The answer does not necessarily need to be a list of packages, a minimum functionality would also be fine, e.g. a POSIX shell and `awk` with GNU extensions.

From what I have found so far:

- all of `coreutils` and `systemd`: https://github.com/NixOS/nixpkgs/blob/ef35de62854fc6fc3ed44e40167b06fa2c35017c/nixos/modules/system/boot/systemd/initrd.nix#L504-L507
- `less` from `less` and `mount`, `umount`, `fsck` from `util-linux`: https://github.com/NixOS/nixpkgs/blob/ef35de62854fc6fc3ed44e40167b06fa2c35017c/nixos/modules/system/boot/systemd/initrd.nix#L513-L518
- filesystem specific progs, e.g. `e2fsprogs`, `btrfs-progs`
   https://github.com/NixOS/nixpkgs/blob/d9cd2584676f574d59455a9c853b854cb1b4123d/nixos/modules/tasks/filesystems/ext.nix#L39
- `find` from `finduilts`: https://github.com/NixOS/nixpkgs/blob/ef35de62854fc6fc3ed44e40167b06fa2c35017c/nixos/modules/system/boot/systemd/initrd-secrets.nix#L49
   The unconditional inclusions of `find` seems to be a (lucky?) mistake/bug as it seems that `find` should only be included if secrets are used.

The interessting question is of course: Which of these are guaranteed, especially when one aspect of the initrd is to minimize is size by not including all binaries like in the case of `util-linux` .

### Steps to reproduce

- Read the NixOS manual and find nothing related to this.
- Read the option description `boot.initrd.systemd.services`.

### Expected behaviour

Proper documentation

### Screenshots

N/A

### Relevant log output

```console
N/A
```

### Additional context

N/A

### System metadata

N/A

### Notify maintainers

No maintainer found, this might be a bug in itself.

Cc'ing systemd maintainers: @flokli @nikstur @ElvishJerricco @LordGrimmauld @aanderse @arianvp
Cc'ing makeInitrdNGTool maintainers: @dasJ @ElvishJerricco @K900

---

**Note for maintainers:** Please tag this issue in your pull request description. (i.e. `Resolves #ISSUE`.)


### I assert that this issue is relevant for Nixpkgs

- [x] I assert that this is a bug and not a support request.
- [x] I assert that this is not a [duplicate of an existing issue](https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+label%3A%220.kind%3A+bug%22+label%3A%226.topic%3A+nixos%22). 
- [x] I assert that I have read the [NixOS Code of Conduct](https://github.com/NixOS/.github/blob/master/CODE_OF_CONDUCT.md) and agree to abide by it.

### Is this issue important to you?

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/514480
