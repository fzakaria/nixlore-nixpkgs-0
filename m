From: "marienz" <marienz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: ntfs3g: unable to mount with kernel ntfs driver
Date: Sun, 02 Aug 2026 11:00:00 +0000
Message-ID: <534620.c5157360476@nixpkgs.nixlore.dev>
In-Reply-To: <534620@nixpkgs.nixlore.dev>
References: <534620@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/534620#issuecomment-5157360476
X-GitHub-Login: marienz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Instead of `boot.supportedFilesystems = lib.mkForce [ ... ]`, `boot.supportedFilesystems.ntfs = lib.mkForce false;` also seems to work.

The migration path seems a little messy... If I understand correctly (see https://lwn.net/Articles/1055062/), the following ntfs filesystem implementations exist:

- The `ntfs` module from kernel <7.1. This module had not been well-maintained, probably should not be used.
- The `ntfs-3g` FUSE module (works, but slower).
- The `ntfs3` kernel module. This was supposed to eventually replace the `ntfs` module when introduced in 2021, but more recently there were concerns about its level of maintenance as well.
- The new `ntfs` module introduced in Linux 7.1.

The problem is that just removing `mount.ntfs` would result in users with a kernel < 7.1 getting the old "ntfs" kernel module. That does seem like the right solution longer-term, as anyone who wants to use the FUSE module can still do so by specifying the filesystem type as "ntfs-3g"...

Something along the lines of "split that symlink out to a separate package, only installed by default on <7.1 kernels" could work, but not sure how practical that is to implement...
