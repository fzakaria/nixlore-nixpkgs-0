From: "jajansen" <jajansen@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] xone{,-dongle-firmware}: various fixes and updates
Date: Sun, 21 Dec 2025 20:14:43 +0000
Message-ID: <472163.c3679394164@nixpkgs.nixlore.dev>
In-Reply-To: <472163@nixpkgs.nixlore.dev>
References: <472163@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/472163#issuecomment-3679394164
X-GitHub-Login: jajansen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Oops, I was too quick. It still fails for me.....
```
[ 3170.569529] xone-dongle 1-5:1.0: Direct firmware load for xone_dongle_02e6.bin failed with error -2
[ 3173.578495] xone-dongle 1-5:1.0: xone_dongle_fw_load: request firmware failed: -2
❯ ls /run/current-system/firmware/xone*
 /run/current-system/firmware/xone-dongle_02e6.bin.zst   /run/current-system/firmware/xone-dongle_02fe.bin.zst
 /run/current-system/firmware/xone-dongle_02f9.bin.zst   /run/current-system/firmware/xone-dongle_091e.bin.zst
``` 

The problem is in the copied **xone-dongle_*** , but the driver is looking for **xone_dongle_*** (notice the first underscore)
