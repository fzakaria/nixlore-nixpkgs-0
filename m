From: "tschan" <tschan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: linux: aggregateModules fails when external kernel modules lack .ko.cer files
Date: Tue, 20 Oct 2026 20:48:33 +0000
Message-ID: <575192.c6301150712@nixpkgs.nixlore.dev>
In-Reply-To: <575192@nixpkgs.nixlore.dev>
References: <575192@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/575192#issuecomment-6301150712
X-GitHub-Login: tschan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The virtualbox and kvmfr kernel modules seem to have the same problem:

```
$ nix log /nix/store/gpdz8lhx73fmp4fxjx7aa5f02dj3abnr-linux-7.3-modules.drv
structuredAttrs is enabled
created 192 symlinks in user environment
structuredAttrs is enabled
kernel version is 7.3.0
cat: misc/vboxnetflt.ko.cer: No such file or directory
cat: misc/vboxnetadp.ko.cer: No such file or directory
cat: kernel/drivers/misc/kvmfr.ko.cer: No such file or directory
cat: misc/vboxdrv.ko.cer: No such file or directory
```
