From: "alexeyabel" <alexeyabel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos/systemd-boot: stops decrypting local volumes after only 2 tries
Date: Fri, 10 Jul 2026 15:37:59 +0000
Message-ID: <534360.c4936966973@nixpkgs.nixlore.dev>
In-Reply-To: <534360@nixpkgs.nixlore.dev>
References: <534360@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/534360#issuecomment-4936966973
X-GitHub-Login: alexeyabel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I can confirm that

```nix
boot.initrd.luks.devices.root.crypttabExtraOpts = [ "tries=0" ];
```

in my configuration.nix solves the problem.

Before applying above configuration, confirm that `root` is the "cryptsetup name" of the root partition:
```
# mount | grep root
/dev/mapper/root on / type ext4 (rw,relatime,x-initrd.mount)
```
