From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gocryptfs: fuse -> fuse3
Date: Mon, 01 Jun 2026 09:30:14 +0000
Message-ID: <526670.c4591284831@nixpkgs.nixlore.dev>
In-Reply-To: <526670@nixpkgs.nixlore.dev>
References: <526670@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/526670#issuecomment-4591284831
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm still not convinced this actually doesn't break fstab usage, the code seems to poke at the `fusermount` binary (not `fusermount3`).

 If everything is already handled in the library code as suggested in your comment on #526161:

> seems that gocryptfs prefers fusermount3 to fusermount since 2021 (via go-fuse dependency)

... we wouldn't need to do anything with $PATH at all?

Can you add a VM test? Creating a gocryptfs, then switching to a specialization that has that mountpoint in `/etc/fstab`?
