From: "nh2" <nh2@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/zfs: improve forceImportRoot docs
Date: Thu, 19 Nov 2026 05:12:10 +0000
Message-ID: <590151.c7000386599@nixpkgs.nixlore.dev>
In-Reply-To: <590151@nixpkgs.nixlore.dev>
References: <590151@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/590151#issuecomment-7000386599
X-GitHub-Login: nh2
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> This NixOS-only option

@adamcstephens what's a non-NixOS-only option? We're in a NixOS option description here.

> I think there's still a bit too much narration.

I think it should definitely say

```
          ZFS has a feature to protect users from accidentally mounting the same file system
          on multiple machines simultaneously (which leads to pool corruption).

          This can usually only happen through

          * hibernation, and then booting another OS that wants to use the same file system
          * shared VM images or shared network-attached drives
```

as that was the main point from https://github.com/NixOS/nixpkgs/pull/495581#pullrequestreview-5963341796. The first thing any user will think when reading "ZFS pools are tied to a single hostid" is "... OK, why? My other FS don't need this." We should make clear that this is some ZFS extra protection against a specific type of mistake, and when that mistake can happen.

Rest looks also OK to me.
