From: "adamcstephens" <adamcstephens@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/zfs: improve forceImportRoot docs
Date: Thu, 19 Nov 2026 04:44:44 +0000
Message-ID: <590151.c6999960997@nixpkgs.nixlore.dev>
In-Reply-To: <590151@nixpkgs.nixlore.dev>
References: <590151@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/590151#issuecomment-6999960997
X-GitHub-Login: adamcstephens
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

How about something like this. I think there's still a bit too much narration.

```
Forcibly import the ZFS root pool(s) during early boot.

ZFS pools are tied to a single hostid. This means that moving
ZFS pools between systems or hostid without first running `zfs export`
will require manual intervention in order for import to succeed.

This NixOS-only option overrides that default ZFS behavior by forcibly 
importing any ZFS root pools on every boot. 

Preferably, setting {option}`networking.hostId` instead of enabling
this option will provide a NixOS managed persistent hostid.

Recovery from boot failures when this is disabled can be achieved by
adding `zfs_force=1` to kernel parameters in your bootloader for a single boot.
```

I feel it's premature to discuss removing this, and would probably not support doing so even though I wouldn't use it. We haven't even shipped the default change in a stable release yet.
