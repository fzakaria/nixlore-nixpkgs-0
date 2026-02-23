From: "DemiMarie" <DemiMarie@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/14] systemd: drop most patches
Date: Mon, 23 Feb 2026 16:15:37 +0000
Message-ID: <488508.rc2841744815@nixpkgs.nixlore.dev>
In-Reply-To: <488508.rc2837917283@nixpkgs.nixlore.dev>
References: <488508@nixpkgs.nixlore.dev> <488508.rc2837917283@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/488508#discussion_r2841744815
X-GitHub-Login: DemiMarie
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/systemd/0001-Start-device-units-for-uninitialised-encrypted-devic.patch b/pkgs/os-specific/linux/systemd/0001-Start-device-units-for-uninitialised-encrypted-devic.patch

I had to add this udev rule:

```udev
ACTION!="remove", SUBSYSTEM=="block", KERNEL=="dm-*", ATTR{dm/name}=="swap", ATTR{dm/uuid}=="CRYPT-PLAIN-swap", ENV{SYSTEMD_READY}="1"
```

for encrypted swap to work properly.  This was with systemd 256 though.  Was this fixed in later versions?
