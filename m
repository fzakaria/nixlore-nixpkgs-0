From: "MMesch" <MMesch@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/14] systemd: drop most patches
Date: Mon, 08 Jun 2026 20:32:44 +0000
Message-ID: <488508.rc3376171363@nixpkgs.nixlore.dev>
In-Reply-To: <488508.rc3315729151@nixpkgs.nixlore.dev>
References: <488508@nixpkgs.nixlore.dev> <488508.rc3315729151@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/488508#discussion_r3376171363
X-GitHub-Login: MMesch
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/systemd/0001-Start-device-units-for-uninitialised-encrypted-devic.patch b/pkgs/os-specific/linux/systemd/0001-Start-device-units-for-uninitialised-encrypted-devic.patch
> @@ -1,29 +0,0 @@
> [...]
> -+++ b/rules.d/99-systemd.rules.in
> -@@ -30,10 +30,6 @@ SUBSYSTEM=="block", ACTION=="add", KERNEL=="dm-*", ENV{DM_NAME}!="?*", ENV{SYSTE
> - # Import previous SYSTEMD_READY state.
> - SUBSYSTEM=="block", ENV{DM_UDEV_DISABLE_OTHER_RULES_FLAG}=="1", ENV{SYSTEMD_READY}=="", IMPORT{db}="SYSTEMD_READY"
> -
> --# Ignore encrypted devices with no identified superblock on it, since
> --# we are probably still calling mke2fs or mkswap on it.
> --SUBSYSTEM=="block", ENV{DM_UUID}=="CRYPT-*", ENV{ID_PART_TABLE_TYPE}=="", ENV{ID_FS_USAGE}=="", ENV{SYSTEMD_READY}="0"

I ran into this as well. Took me 4h to end up here, and glad to find I'm not alone :)

Adding the fix below to hardware-configuration.nix solved it for me (note the 99-zz prefix to make sure the rule comes last)

```
  boot.initrd.services.udev.packages = [
    (pkgs.writeTextDir "etc/udev/rules.d/99-zz-cryptkey-ready.rules" ''
      SUBSYSTEM=="block", ENV{DM_UUID}=="CRYPT-*", ENV{DM_NAME}=="cryptkey", ENV{SYSTEMD_READY}="1"
    '')
  ];
```
