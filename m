From: "ElvishJerricco" <ElvishJerricco@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] systemd: use (u)mount binaries from /run/wrappers/bin/
Date: Sun, 24 May 2026 18:19:14 +0000
Message-ID: <523349.r4353233092@nixpkgs.nixlore.dev>
In-Reply-To: <523349@nixpkgs.nixlore.dev>
References: <523349@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/523349#pullrequestreview-4353233092
X-GitHub-Login: ElvishJerricco
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

> Relevant part: root is not necessary to deal with fuse filesystems. This means fuse should not require suid at all to unmount fuse file systems.

@LordGrimmauld This isn't exactly right. You *must* have privileges to do mount / umount syscalls. This is still true for fuse. But with suid-less `mount`, it still ends up calling suid-ful `fusermount3`, which ends up being the one able to do the `mount` syscall. Unprivileged users *can* unmount fuse file systems with `fusermount3 -u`, but again that's using a suid binary. Critically, *the `umount` command does not do this*; it doesn't call out to `fusermount3` and just tries to do the `umount` syscall itself, which doesn't work if it doesn't have privileges.

The `-c` patch in util-linux doesn't really have anything to do with this; all it does is ignore the `-c` flag entirely for non-root users (the code kinda looks like it means `-c` skips `suid_drop` altogether, but that isn't what's happening; it's `continue`'ing the option parsing loop, meaning the only effect is that `-c` does nothing; the options that cause it to drop suid still cause it to drop suid).

All that said, I have *no idea* how the user with the old systemd issue thought it was resolved, if they were using NixOS. I assume they must not have been using NixOS when they confirmed the fix. You do actually have to use a suid binary to unmount a fuse file system as an unprivileged user, whether that's `umount` or `fusermount3 -u`. So resolving this issue certainly will require some kind of suid, unfortunately.
