From: "hmenke" <hmenke@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos/boot: system no longer boots with systemd stage 1
Date: Thu, 04 Jun 2026 10:51:20 +0000
Message-ID: <527478.c4621448243@nixpkgs.nixlore.dev>
In-Reply-To: <527478@nixpkgs.nixlore.dev>
References: <527478@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/527478#issuecomment-4621448243
X-GitHub-Login: hmenke
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@ElvishJerricco You are a genius! At least in my VM example, this now works to get a bootable configuration with zero modifications to the encryption setup.

```nix
{ config, lib, pkgs, ... }:
{
  boot.initrd.services.udev.packages = [
    # We need to override 99-systemd.rules, so we bump to A0-*
    (pkgs.writeTextDir "etc/udev/rules.d/A0-luks.rules" ''
      # Mark encrypted devices as ready even if they don't have an identified superblock
      SUBSYSTEM=="block", ENV{DM_UUID}=="CRYPT-*", ENV{SYSTEMD_READY}="1"
    '')
  ];
  boot.initrd.systemd.services."zfs-import-rpool".after = [ "dev-mapper-cryptkey.device" ];
  boot.initrd.systemd.services."cryptkey-close" = {
    description = "Don't keep the cryptkey available all the time";
    wantedBy = [ "initrd.target" ];
    before = [ "initrd.target" ];
    after = [ "initrd-fs.target" ];
    serviceConfig = {
      Type = "oneshot";
      ExecStart = "${config.boot.initrd.systemd.package}/bin/systemd-cryptsetup detach cryptkey";
    };
  };
}
```
