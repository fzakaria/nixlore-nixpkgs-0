From: "prusnak" <prusnak@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gocryptfs: fuse -> fuse3
Date: Mon, 01 Jun 2026 10:12:54 +0000
Message-ID: <526670.c4591621775@nixpkgs.nixlore.dev>
In-Reply-To: <526670@nixpkgs.nixlore.dev>
References: <526670@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/526670#issuecomment-4591621775
X-GitHub-Login: prusnak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Here's code in gocryptfs asking `fusermount -V` for its version string: https://github.com/rfjakob/gocryptfs/blob/1a03e993cf898bd66125d88dcd682dc056a398d6/mount.go#L528-L545

Yes, but that is only to determine whether `fusermount` is v2 or v3 and it is only called from here where the nonempty param is added (not supported in v3):

https://github.com/rfjakob/gocryptfs/blob/1a03e993cf898bd66125d88dcd682dc056a398d6/mount.go#L425-L429

I guess some distros package fusermount3 as fusermount and this check handles it in order not to pass `nonempty` param to fusermount3 disguised as fusermount.
