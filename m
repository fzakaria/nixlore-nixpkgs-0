From: "PaulGrandperrin" <PaulGrandperrin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] systemd: use (u)mount binaries from /run/wrappers/bin/
Date: Sun, 24 May 2026 22:52:27 +0000
Message-ID: <523349.c4530415667@nixpkgs.nixlore.dev>
In-Reply-To: <523349@nixpkgs.nixlore.dev>
References: <523349@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/523349#issuecomment-4530415667
X-GitHub-Login: PaulGrandperrin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think I just found the elegant solution we were looking for! @ElvishJerricco 

It was under my eyes but I didn't see it! 

In the last strace logs I shared, `umount` isn't only looking for fstype specific umount helpers, it's also looking for a generic `umount.fuse`!

So we can just create one shim that calls `fusermount -u` and that would solve the issue for all fuse filesystems. 

Fstab user mounts (that would be mounted from a systemd user mount unit) would still not work but maybe that's acceptable?
