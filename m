From: "chetgurevitch" <chetgurevitch@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/bcachefs: add boot.bcachefs.package
Date: Mon, 15 Sep 2025 00:26:18 +0000
Message-ID: <442667.c3290094538@nixpkgs.nixlore.dev>
In-Reply-To: <442667@nixpkgs.nixlore.dev>
References: <442667@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/442667#issuecomment-3290094538
X-GitHub-Login: chetgurevitch
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I also ran into issues in 25.05 from the outdated bcachefs-tools, some details [here](https://github.com/NixOS/nixpkgs/issues/430637). It also applies to commands like subvolume creation, and I've gotten the same error trying to boot from subvolumes, not sure if it's because of that or just because I point at /dev/disk/by-partlabel. Promoting 1.25.3 should fix things.

Kent's said the DKMS module [will be part of bcachefs-tools](https://www.reddit.com/r/bcachefs/comments/1n7jx21/comment/nc872lz/?context=3), so it will be versioned and there shouldn't be anything to worry about. As far as I understand the latest bcachefs-tools should work fine with older kernel versions as well.

Edit: [Updated](https://github.com/NixOS/nixpkgs/issues/430637#issuecomment-3290144772) bcachefs-tools to 1.31.0 and confirmed everything's working again.
