From: "beviu" <beviu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Dedup bcachefs filesystems before unlocking
Date: Tue, 23 Sep 2025 06:26:17 +0000
Message-ID: <429126.c3322595718@nixpkgs.nixlore.dev>
In-Reply-To: <429126@nixpkgs.nixlore.dev>
References: <429126@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/429126#issuecomment-3322595718
X-GitHub-Login: beviu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

About that PR, removing Nixpkgs' bcachefs unlock service was exactly my goal 😄. I've tried it with this change and there are some issues:
- ~~The mount unit needs to have its `KeyringMode` set to `shared` or `inherit`.~~ EDIT: This is not needed. It's already the default since https://github.com/systemd/systemd/pull/8172.
- The prompt from bcachefs-tools doesn't say what is being mounted unlike the current unlock service. I've tried putting the mount destination in the prompt but when we are mounting a subvolume using the X-mount.subdir option, it gets the wrong path because util-linux's mount handles the X-mount.subdir option by  mounting the FS on a temporary location (`/run/mount/tmptgt`) first and then bind mounting the subdirectory to the real target (I think).

  I wonder if bcachefs could have its own `subvol` option directly like btrfs. Then we could use that instead of X-mount.subdir and the mount destination would be meaningful again.
- Mounts sometimes fail with an `EBUSY` error. I can still press enter to let systems retry and and it boots eventually. This is worse when the FS takes longer to mount (eg. when it does fsck).
