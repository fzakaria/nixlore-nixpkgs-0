From: "Sir-Walrus" <Sir-Walrus@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: wine: `nix store optimise` breaks wine
Date: Sat, 20 Sep 2025 17:57:36 +0000
Message-ID: <444543.c3315141377@nixpkgs.nixlore.dev>
In-Reply-To: <444543@nixpkgs.nixlore.dev>
References: <444543@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/444543#issuecomment-3315141377
X-GitHub-Login: Sir-Walrus
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The Nix store does not follow traditional Unix filesystem behavior about inode uniqueness. Wine expects traditional inode uniqueness.

You certainly can argue Wine is the buggy one, but "can't complain" is an unwarrantedly strong position.

Yes, files' contents (or even parts thereof) can be deduplicated on newer filesystems using reflinks; this saves the space, as Nix wants, but preserves application-visible filesystem behavior, as Wine wants. If Nix were to switch to that, it would solve this issue.

Unfortunately, of the common filesystems, only btrfs, bcachefs and xfs support reflinks - ext4 does not. ([Source](https://unix.stackexchange.com/questions/631237/in-linux-which-filesystems-support-reflinks))

Another solution would be to tell Wine to include the desired unixlib filename in the DLLs' content; that way, they're not identical and won't be merged.

A third solution would be tell Nix to only deduplicate files across different Wine versions, never within the same one.
