From: "lennartmueh" <lennartmueh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] restic: add fuse3
Date: Fri, 04 Dec 2026 11:46:45 +0000
Message-ID: <545238.c7410545029@nixpkgs.nixlore.dev>
In-Reply-To: <545238@nixpkgs.nixlore.dev>
References: <545238@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/545238#issuecomment-7410545029
X-GitHub-Login: lennartmueh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hi, thanks for your work on this, but I think you missed one fix which leads to failing mounts.

```zsh
$ restic mount -r /data/backups/redacted /mnt/restic
enter password for repository:
repository 40c210c4 opened (version 2, compression level auto)
found 2 old cache directories in /root/.cache/restic, run `restic cache --cleanup` to remove them
[0:00] 100.00%  71 / 71 index files loaded
fusermount: exec: "fusermount": executable file not found in $PATH
```

You'd need to symlink `fusermount3` to `fusermount`. The library restic uses in that real old version hardcoded `fusermount`… https://github.com/anacrolix/fuse/blob/v0.3.1/mount_linux.go#L80

```zsh
$ ls /nix/store/dacm6ikv1rl2c4fajhh80229gqpbylcg-fuse-3.18.2-bin/bin
fusermount3  mount.fuse3
```

Can you look into this?

They released a v5.0 a few hours ago which adds fuse3 support by the way https://github.com/anacrolix/fuse/blob/v0.5.0/CHANGELOG.md

**For anyone coming here hastily trying to restore backups**, this quick (and dirty) fix helped:

```zsh
$ ln -s /nix/store/dacm6ikv1rl2c4fajhh80229gqpbylcg-fuse-3.18.2-bin/bin/fusermount3 /tmp/fusermount-compat/fusermount
$ PATH=/tmp/fusermount-compat:$PATH restic mount -r data/backups/redacted /mnt/restic
