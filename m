From: "GrimmTheShrimp" <GrimmTheShrimp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] systemd: use (u)mount binaries from /run/wrappers/bin/
Date: Sat, 23 May 2026 14:18:56 +0000
Message-ID: <523349.c4525634505@nixpkgs.nixlore.dev>
In-Reply-To: <523349@nixpkgs.nixlore.dev>
References: <523349@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/523349#issuecomment-4525634505
X-GitHub-Login: GrimmTheShrimp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> This issue has been fixed in upstream systemd (actually in util-linux: https://github.com/systemd/systemd/issues/17788#issuecomment-736942115) but the issue persists only on NixOS.

This doesn't make sense. The initial report was done by a NixOS user, and the same user confirmed the fix. SUID bit on `mount`/`umount` are for "Non-superuser mounts" which need to explicitly be defined in `/etc/fstab`, which fuse does not fall under.

According to the man page:
> Since util-linux 2.35, mount does not exit when user permissions are inadequate according to libmount’s internal security rules. Instead,  it drops  suid  permissions  and  continues  as regular non-root user. This behavior supports use-cases where root permissions are not necessary (e.g., fuse filesystems, user namespaces, etc).

Relevant part: root is not necessary to deal with fuse filesystems. This means fuse should not require suid at all to unmount fuse file systems.

The upstream util-linux "solution" of assuming SUID and just not dropping permissions on `-c` is horrible. We want to get rid of SUID, not introduce more dependencies on `/run` and SUID. I have severe doubts about this approach here...
