From: "rebmit" <rebmit@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/etc-overlay: ship empty /etc/machine-id placeholder on immutable /etc
Date: Tue, 09 Jun 2026 15:09:30 +0000
Message-ID: <529950.c4661166317@nixpkgs.nixlore.dev>
In-Reply-To: <529950@nixpkgs.nixlore.dev>
References: <529950@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/529950#issuecomment-4661166317
X-GitHub-Login: rebmit
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> the generated id is never committed

You're right, I missed that in the previous PR. The symlink setup requires modifying `systemd-machine-id-commit.service` like this to work, which guarantees proper first-boot semantics as long as `/var/lib/nixos` is persisted.

```nix
  environment.etc."machine-id" = {
    source = "/var/lib/nixos/etc/machine-id";
    mode = "direct-symlink";
  };

  boot.initrd.systemd.tmpfiles.settings.machine-id."/sysroot/var/lib/nixos/etc/machine-id".f = {
    argument = "uninitialized";
  };

  systemd.services.systemd-machine-id-commit = {
    unitConfig.ConditionPathIsMountPoint = [
      ""
      "/var/lib/nixos/etc/machine-id"
    ];
    serviceConfig.ExecStart = [
      ""
      "systemd-machine-id-setup --commit --root /var/lib/nixos"
    ];
  };
```

> I think it's more correct to have an empty regular file in the etc image

That makes sense. Though personally, I still slightly prefer the symlink approach for consistency with how we handle `userborn` / `sysusers`.
