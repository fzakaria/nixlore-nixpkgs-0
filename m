From: "xoconoch" <xoconoch@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nut: race condition on boot apparent regression from 25.11 to 26.05
Date: Sat, 30 May 2026 17:04:47 +0000
Message-ID: <525205.c4583504829@nixpkgs.nixlore.dev>
In-Reply-To: <525205@nixpkgs.nixlore.dev>
References: <525205@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/525205#issuecomment-4583504829
X-GitHub-Login: xoconoch
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This happened to me on one of my machines using 25.11, I haven't tried to update yet. The fix was to add this:
```
systemd.services.upsdrv = {
  after = [ "systemd-udev-settle.service" ];
  wants = [ "systemd-udev-settle.service" ];
};
```
