From: "andre4ik3" <andre4ik3@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/systemd-initrd: silence various warnings
Date: Fri, 15 Aug 2025 23:48:38 +0000
Message-ID: <432704.c3193013414@nixpkgs.nixlore.dev>
In-Reply-To: <432704@nixpkgs.nixlore.dev>
References: <432704@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/432704#issuecomment-3193013414
X-GitHub-Login: andre4ik3
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Trying to build `nixosTests.systemd-initrd-simple`, it freezes immediately with `systemd[1]: Freezing execution.` Not sure why.

Interesting. I ran the test for `ProtectSystem=false` but not for making an empty `/usr`, since I assumed (wrongly) it would work. Perhaps making an empty `/usr` won't work after all. I'll revert it back to the previous approach.

The "Freezing execution" means systemd crashed. It looks like it does make `/usr` read-only successfully, so something later must behave differently when `ProtectSystem` takes effect which causes it to crash:

```
machine # [    2.532235] Run /init as init process
machine # [    2.653999] input: QEMU QEMU USB Keyboard as /devices/platform/4010000000.pcie/pci0000:00/0000:00:0a.0/usb1/1-1/1-1:1.0/0003:0627:0001.0001/input/input1
machine # [    2.661354] systemd[1]: Successfully made /usr/ read-only.
machine # [    2.671333] systemd[1]: systemd 257.6 running in system mode (+PAM +AUDIT -SELINUX +APPARMOR +IMA +IPE +SMACK +SECCOMP +GCRYPT -GNUTLS +OPENSSL +ACL +BLKID +CURL +ELFUTILS +FIDO2 +IDN2 -IDN +IPTC +KMOD +LIBCRYPTSETUP +LIBCRYPTSETUP_PLUGINS +LIBFDISK +PCRE2 +PWQUALITY +P11KIT +QRENCODE +TPM2 +BZIP2 +LZ4 +XZ +ZLIB +ZSTD +BPF_FRAMEWORK -BTF -XKBCOMMON +UTMP -SYSVINIT +LIBARCHIVE)
machine # [    2.672085] systemd[1]: Detected virtualization qemu.
machine # [    2.672391] systemd[1]: Detected architecture arm64.
machine # [    2.672640] systemd[1]: Running in initrd.
machine # [    2.676972] systemd[1]: Freezing execution.
```
