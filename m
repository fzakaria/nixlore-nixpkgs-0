From: "MMesch" <MMesch@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Revert "systemd: drop 0001-Start-device-units-for-uninitialised-encrypted-devic.patch"
Date: Mon, 08 Jun 2026 20:36:24 +0000
Message-ID: <525118.c4653301344@nixpkgs.nixlore.dev>
In-Reply-To: <525118@nixpkgs.nixlore.dev>
References: <525118@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/525118#issuecomment-4653301344
X-GitHub-Login: MMesch
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ran into this today as well. First time NixOS hangs on boot after update in 7 years :)

The fix below worked for me:

```
  boot.initrd.services.udev.packages = [
    (pkgs.writeTextDir "etc/udev/rules.d/99-zz-cryptkey-ready.rules" ''
      SUBSYSTEM=="block", ENV{DM_UUID}=="CRYPT-*", ENV{DM_NAME}=="cryptkey", ENV{SYSTEMD_READY}="1"
    '')
  ];
```
