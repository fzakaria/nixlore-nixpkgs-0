From: "lennartmueh" <lennartmueh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/doc: recommend formatting ext4 disks with a lower bytes-per-inode ratio
Date: Thu, 24 Sep 2026 05:37:09 +0000
Message-ID: <566013.r5300153942@nixpkgs.nixlore.dev>
In-Reply-To: <566013@nixpkgs.nixlore.dev>
References: <566013@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/566013#pullrequestreview-5300153942
X-GitHub-Login: lennartmueh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks for your work on this @herbetom.

Lowering the inode ratio reduces the storage space capacity for the drive since it adds metadata overhead to the filesystem.

It's just a difference of a few 100 MB for a 20 GB drive (and helps with such a small drive for sure), but a couple of GB for a 1-2 TB drive.

I am sure everybody of us once ran into this inode issue with the Nix store, but I am not sure if we want to recommend this as a setting for all new users.

I'd rather recommend to garbage collect or add other ways to fix inodes problems. This might seem opinionated otherwise.
