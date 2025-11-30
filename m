From: "rhelmot" <rhelmot@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos/stage-1: failed to boot system with zfs root
Date: Sun, 30 Nov 2025 06:50:10 +0000
Message-ID: <457782.c3592284985@nixpkgs.nixlore.dev>
In-Reply-To: <457782@nixpkgs.nixlore.dev>
References: <457782@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/457782#issuecomment-3592284985
X-GitHub-Login: rhelmot
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I also encountered this issue. I found that it was only necessary to set the zfsutil option on the root mountpoint, and that if I set that option on other early-boot mountpoints like /nix, then it would fail to boot. My configuration is such that all of my early mountpoints (/, /nix, and others) are legacy mounts in the zfs metadata.

Seconding that this should be added to release notes.
