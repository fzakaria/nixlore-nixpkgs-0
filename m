From: "sydneymeyer" <sydneymeyer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Nixos no longer boots since kernel 6.17
Date: Sat, 11 Oct 2025 22:21:17 +0000
Message-ID: <449939.c3393700266@nixpkgs.nixlore.dev>
In-Reply-To: <449939@nixpkgs.nixlore.dev>
References: <449939@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/449939#issuecomment-3393700266
X-GitHub-Login: sydneymeyer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

FWIW, i'm unsure about whether my system did actually use systemd in initrd indeed (how to check?), but it did just boot fine.
I only just added "boot.initrd.systemd.enable = true;" to my fairly simple and similar setup, i.e. unstable, linux 6.17.1, lanzaboote, luks+btrfs, framework 13 amd gen1.

Below are the earliest entries with "systemd" in the logs for the boot of this generation:
```Oct 11 23:46:29 fw kernel: Freeing unused kernel image (rodata/data gap) memory: 640K
Oct 11 23:46:29 fw kernel: x86/mm: Checked W+X mappings: passed, no W+X pages found.
Oct 11 23:46:29 fw kernel: Run /init as init process
Oct 11 23:46:29 fw kernel:   with arguments:
Oct 11 23:46:29 fw kernel:     /init
Oct 11 23:46:29 fw kernel:   with environment:
Oct 11 23:46:29 fw kernel:     HOME=/
Oct 11 23:46:29 fw kernel:     TERM=linux
Oct 11 23:46:29 fw systemd[1]: Inserted module 'autofs4'
Oct 11 23:46:29 fw systemd[1]: Successfully made /usr/ read-only.
Oct 11 23:46:29 fw systemd[1]: systemd 257.9 running in system mode (+PAM +AUDIT -SELINUX +APPARMOR +IMA +IPE +SMACK +SECCOM>
Oct 11 23:46:29 fw systemd[1]: Detected architecture x86-64.
Oct 11 23:46:29 fw systemd[1]: Running in initrd.
Oct 11 23:46:29 fw kernel: fbcon: Taking over console
Oct 11 23:46:29 fw systemd[1]: Hostname set to <fw>.
Oct 11 23:46:29 fw systemd[1]: Initializing machine ID from random generator.
Oct 11 23:46:29 fw kernel: Console: switching to colour frame buffer device 141x47
Oct 11 23:46:29 fw systemd[1]: Queued start job for default target Initrd Default Target.
Oct 11 23:46:29 fw systemd[1]: Created slice Slice /system/modprobe.
Oct 11 23:46:29 fw systemd[1]: Created slice Slice /system/systemd-cryptsetup.
Oct 11 23:46:29 fw systemd[1]: Started Dispatch Password Requests to Console Directory Watch.
Oct 11 23:46:29 fw systemd[1]: Expecting device /dev/disk/by-uuid/2e4d293c-73e9-4885-afb1-40c9a74d7624...
Oct 11 23:46:29 fw systemd[1]: Expecting device /dev/disk/by-uuid/30ccca2f-a1ec-4366-885a-f65260189c51...
Oct 11 23:46:29 fw systemd[1]: Expecting device /dev/tpmrm0...
Oct 11 23:46:29 fw systemd[1]: Reached target Path Units.```edit:
TPM enabled (i think, will check), but unused (that is no luks keys stored in the tpm).
This is on 25.11.20251007.c9b6fb7.
