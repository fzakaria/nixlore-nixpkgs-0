From: "amalgame21" <amalgame21@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: linux: aggregateModules fails when external kernel modules lack .ko.cer files
Date: Fri, 11 Dec 2026 06:40:24 +0000
Message-ID: <575192.c7612400386@nixpkgs.nixlore.dev>
In-Reply-To: <575192@nixpkgs.nixlore.dev>
References: <575192@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/575192#issuecomment-7612400386
X-GitHub-Login: amalgame21
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`linuxPackages.tbs` kernel module also affected on NixOS 26.11.

```
created 16 symlinks in user environment
kernel version is 6.12.120
cat: updates/extra/media/tuners/qm1d1b0004.ko.cer: No such file or directory
cat: updates/extra/media/usb/em28xx/em28xx-alsa.ko.cer: No such file or directory
cat: updates/extra/media/i2c/mt9v011.ko.cer: No such file or directory
cat: updates/extra/media/v4l2-core/v4l2-h264.ko.cer: No such file or directory
cat: updates/extra/media/usb/gspca/gspca_sq930x.ko.cer: No such file or directory
cat: updates/extra/media/usb/gspca/gspca_cpia1.ko.cer: No such file or directory
.....
.....
```

I tried looked into the kernel module but its packaging is quite different from other module. I have no idea how to make it install through `modules_install` so I have opened an issue here: https://github.com/NixOS/nixpkgs/issues/600381
