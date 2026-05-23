From: "PaulGrandperrin" <PaulGrandperrin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] systemd: use (u)mount binaries from /run/wrappers/bin/
Date: Sat, 23 May 2026 14:53:21 +0000
Message-ID: <523349.c4525726137@nixpkgs.nixlore.dev>
In-Reply-To: <523349@nixpkgs.nixlore.dev>
References: <523349@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/523349#issuecomment-4525726137
X-GitHub-Login: PaulGrandperrin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> This doesn't make sense.

I'm not making things up.

```sh
$ systemctl stop --user 'home-paulg-Google\\x20Drive.mount'
Job failed. See "journalctl -xe" for details.

$ journalctl -b --user -u 'home-paulg-Google\\x20Drive.mount'
May 23 15:06:37 nixos-g1a systemd[4024]: Mounting Mount Google Drive with rclone on fuse...
May 23 15:06:39 nixos-g1a systemd[4024]: Mounted Mount Google Drive with rclone on fuse.
May 23 16:47:09 nixos-g1a systemd[4024]: Unmounting Mount Google Drive with rclone on fuse...
May 23 16:47:09 nixos-g1a umount[19156]: umount: /home/paulg/Google Drive: must be superuser to unmount.
May 23 16:47:09 nixos-g1a systemd[4024]: home-paulg-Google\x20Drive.mount: Mount process exited, code=exited, status=32/n/a
May 23 16:47:09 nixos-g1a systemd[4024]: Failed unmounting Mount Google Drive with rclone on fuse.

$ sudo strings /run/wrappers/bin/umount|rg umount
/nix/store/zca0hp2i6c5yxbaxpl6x76mxc2b0aiqm-util-linux-2.42-bin/bin/umount

$ /nix/store/zca0hp2i6c5yxbaxpl6x76mxc2b0aiqm-util-linux-2.42-bin/bin/umount /home/paulg/Google\ Drive
umount: /home/paulg/Google Drive: must be superuser to unmount.

$ /run/wrappers/bin/umount /home/paulg/Google\ Drive
# success
```

Maybe `util-linux`'s solution is horrible, I didn't look at it.

@LordGrimmauld so you recommend I try to patch `util-linux` ?
