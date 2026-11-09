From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: freebsd: bootstrap files built with patchelf 0.19.2 hold a find, sed, tar, and xargs that FreeBSD cannot execute
Date: Mon, 09 Nov 2026 04:36:55 +0000
Message-ID: <584846.c6732357486@nixpkgs.nixlore.dev>
In-Reply-To: <584846@nixpkgs.nixlore.dev>
References: <584846@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/584846#issuecomment-6732357486
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Did you unpack the tarball by hand?  The problem is `patchelf` within
that tarball, which is used by `unpack-bootstrap-files.sh` during
unpacking.  If you did it manually, I'm assuming
`unpack-bootstrap-files.sh` never ran, and that explains why you are
unable to reproduce it.
