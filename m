From: "anglesideangle" <anglesideangle@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: nixos/etc: no handling of /etc/machine-id with readonly /etc
Date: Mon, 25 May 2026 04:34:32 +0000
Message-ID: <523878@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/523878
X-GitHub-Login: anglesideangle
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (26.11)

### Describe the bug

Systemd requires the presence of an `/etc/machine-id` file in order to properly initialize various services, such as tmpfiles, logging, and networking. If this file is not present, systemd will print:

```
System cannot boot: Missing /etc/machine-id and /etc/ is read-only.
Booting up is supported only when:
1) /etc/machine-id exists and is populated.
2) /etc/machine-id exists and is empty.
3) /etc/machine-id is missing and /etc/ is writable.
```

which aptly describes the options. Note that boot does not stop or fail when this is printed, but subsequent systemd components will probably fail.

### Steps to reproduce

A minimal reproduction of this issue can be found in the following expression:

```nix
pkgs.testers.nixosTest {
  name = "immutable-etc-test";

  nodes.machine =
    { pkgs, modulesPath, ... }:
    {
      imports = [ "${modulesPath}/profiles/image-based-appliance.nix" ];
      system.etc.overlay.enable = true;
      system.etc.overlay.mutable = false;
      systemd.sysusers.enable = true;
    };

  testScript = ''
    machine.wait_for_unit("multi-user.target")
  '';
}
```

via `nix build -L` or similar. The relevant part of the logs from doing so is attached in this issue. You can also evaluate an existing nixos test with this issue present via `nix build nixpkgs#nixosTests.activation-etc-overlay-immutable -L`, in which several failures occur from the lack of `/etc/machine-id` and the test hangs.

### Expected behaviour

The simplest expected behavior here is to have `system.etc.overlay.mutable = false;` implicitly set a blank `/etc/machine-id` (`environment.etc."machine-id".text = lib.mkDefault "";` or similar). As systemd says in its error message, this would allow systemd to bind mount over it with a newly generated machine-id. The prior issue #268995 might be relevant.

### Screenshots

_No response_

### Relevant log output

```console
vm-test-run-immutable-etc-test> machine # [    5.024258] systemd[1]: systemd 260.1 running in system mode (+PAM +AUDIT -SELINUX +APPARMOR +IMA +IPE +SMACK +SECCOMP +GCRYPT -GNUTLS +OPENSSL +ACL +BLKID +CURL +ELFUTILS +FIDO2 +IDN2 +KMOD +LIBCRYPTSETUP +LIBCRYPTSETUP_PLUGINS +LIBFDISK +PCRE2 +PWQUALITY +P11KIT +QRENCODE +TPM2 +BZIP2 +LZ4 +XZ +ZLIB +ZSTD +BPF_FRAMEWORK -BTF -XKBCOMMON +UTMP +LIBARCHIVE)
vm-test-run-immutable-etc-test> machine # [    5.029326] systemd[1]: Detected virtualization kvm.
vm-test-run-immutable-etc-test> machine # [    5.030321] systemd[1]: Detected architecture x86-64.
vm-test-run-immutable-etc-test> machine # [    5.031348] systemd[1]: Detected first boot.
vm-test-run-immutable-etc-test> machine # [    5.036993] systemd[1]: System cannot boot: Missing /etc/machine-id and /etc/ is read-only.
vm-test-run-immutable-etc-test> machine # [    5.040954] systemd[1]: Booting up is supported only when:
vm-test-run-immutable-etc-test> machine # [    5.042031] systemd[1]: 1) /etc/machine-id exists and is populated.
vm-test-run-immutable-etc-test> machine # [    5.043180] systemd[1]: 2) /etc/machine-id exists and is empty.
vm-test-run-immutable-etc-test> machine # [    5.044257] systemd[1]: 3) /etc/machine-id is missing and /etc/ is writable.
```

### Additional context

It seems like this issue should have been caught by tests, such as `activation-etc-overlay-immutable` failing when they hang for a long time and have all their individual targets fail. I am going to look into this further, as I am not currently very familiar with the nixos testing and CI infrastructure.

### System metadata

 - system: `0`
 - host os: `Linux 7.0.9, NixOS, 26.05 (Yarara), 26.05.20260523.2991645`
 - multi-user?: `no`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.34.7`
 - nixpkgs: `not found`


note: I have `pure-eval = true` enabled. My system is x86_64-linux and all testing was done on the latest nixos-unstable.

### Notify maintainers

Apologies, I'm not sure who counts as a maintainer here

@nikstur 
@r-vdp 
@Mic92 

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
GitHub: https://github.com/NixOS/nixpkgs/issues/523878
