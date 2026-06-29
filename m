From: "whispersofthedawn" <whispersofthedawn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] acl: 2.3.2 -> 2.4.0
Date: Mon, 29 Jun 2026 19:12:09 +0000
Message-ID: <536757.c4836073600@nixpkgs.nixlore.dev>
In-Reply-To: <536757@nixpkgs.nixlore.dev>
References: <536757@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/536757#issuecomment-4836073600
X-GitHub-Login: whispersofthedawn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

breaks `gnutar`, investigating

EDIT: ah fun. gnutar [defines some functions](https://cgit.git.savannah.gnu.org/cgit/tar.git/tree/src/xattrs.c#n135) with names that conflict with new ones from acl. different signatures, too. no idea what to do here. there is an available patch on the tar mailing list: https://lists.gnu.org/archive/html/bug-tar/2026-06/msg00013.html, but it doesn't apply cleanly and i don't think i feel comfortable resolving conflicts ad-hoc in C.
