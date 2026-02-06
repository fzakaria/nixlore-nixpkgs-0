From: "Twey" <Twey@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ecryptfs: drop
Date: Fri, 06 Feb 2026 18:14:29 +0000
Message-ID: <479934.c3861919508@nixpkgs.nixlore.dev>
In-Reply-To: <479934@nixpkgs.nixlore.dev>
References: <479934@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/479934#issuecomment-3861919508
X-GitHub-Login: Twey
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

ecryptfs [seems to be](https://git.kernel.org/pub/scm/linux/kernel/git/torvalds/linux.git/log/fs/ecryptfs) receiving active updates.  There's some discussion about possibly beginning a slow deprecation procedure (starting with removing write support) in the future.

fscrypt isn't really a viable migration path for people using ecryptfs on unsupported or uncontrolled filesystems (e.g. remote cloud backups, which was always a primary target for ecryptfs).  Maybe [CryFS](https://www.cryfs.org/) or [gocryptfs](https://nuetzlich.net/gocryptfs/comparison/), though performance seems to be worse and (since they aren't maintained in the kernel) I'd consider stability guarantees to be a little less reliable, which is always a bit scary for this sort of thing — nobody wants to find their backups unrecoverable in a few years.
