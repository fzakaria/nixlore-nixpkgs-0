From: "tricktron" <tricktron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/vmware-guest: use fuse3 for vmblock mount
Date: Sat, 28 Nov 2026 15:33:56 +0000
Message-ID: <581265.c7241563758@nixpkgs.nixlore.dev>
In-Reply-To: <581265@nixpkgs.nixlore.dev>
References: <581265@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/581265#issuecomment-7241563758
X-GitHub-Login: tricktron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This fixes the issue. Until this pr merges you can use the following in your nixos config:

```nix
  # shortcut: copy of vmware-guest's vmblock mount with Type=fuse3, since FUSE 2
  # (mount.fuse) is gone; drop when https://github.com/NixOS/nixpkgs/pull/581265
  # lands. listToAttrs keeps the first unit per name, so mkBefore wins.
  systemd.mounts = lib.mkBefore [
    {
      description = "VMware vmblock fuse mount";
      unitConfig.ConditionVirtualization = "vmware";
      what = lib.getExe' config.virtualisation.vmware.guest.package "vmware-vmblock-fuse";
      where = "/run/vmblock-fuse";
      type = "fuse3";
      options = "subtype=vmware-vmblock,default_permissions,allow_other";
      wantedBy = [ "multi-user.target" ];
    }
  ];
```
