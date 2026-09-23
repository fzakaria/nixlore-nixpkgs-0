From: "usovalx" <usovalx@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/hddtemp: fix start script to work with strictShellChecks enabled
Date: Wed, 23 Sep 2026 00:56:37 +0000
Message-ID: <469112.c5787122716@nixpkgs.nixlore.dev>
In-Reply-To: <469112@nixpkgs.nixlore.dev>
References: <469112@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/469112#issuecomment-5787122716
X-GitHub-Login: usovalx
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Whoah, this is dirty tricks:
```
hardware.sensor.hddtemp.drives = lib.mkForce [
  "/dev/sda"
  "/dev/disk/by-id/ata-WDC_WDS100T1R0A-68A4W0_25143R801025"
  "`find /dev/disk/by-id -name \"scsi*\" -and -not -name \"*-part*\" -printf \"%p \"`"
  ];
```
