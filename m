From: "GrimmTheShrimp" <GrimmTheShrimp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos/modules/virtualisation/vmware-guest.nix: Unable to mount filesystem after flake update
Date: Mon, 06 Jul 2026 09:23:22 +0000
Message-ID: <536590.c4891157387@nixpkgs.nixlore.dev>
In-Reply-To: <536590@nixpkgs.nixlore.dev>
References: <536590@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/536590#issuecomment-4891157387
X-GitHub-Login: GrimmTheShrimp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The problem is, the `/nix/store/<...>/bin/fusermount3` entry will never have SUID bits, because that is something nix just doesn't support. The store is world-readable and supposed to be "innate" - the ability to create SUID root binaries in the store would give any member of nix allowed-users trivial local privilege escalation.

`vmhgfs` throws a `No such file or directory`, strongly suggesting it is not looking in the correct place for `fusermount3` binary. It may make sense to run `strace` or similar, to check how it is actually trying to call the `exec` syscall.

If you want the SUID `fusermount3` binary (which is what you want in any scenario where you aren't root / do not have immediate permission to mount file systems), you need to point to a file system which actually allows SUID, such as `/run/wrappers/bin/fusermount3` (which is set up on a tmpfs each time nixos activates a generation). I understand this may interfere with non-NixOS packages, in which a compromise could be using `fusermount3` from `$PATH` (i.e., remove the prefix). This may have issues of its own (such as path confusions), but should work on both NixOS and non-NixOS systems.
