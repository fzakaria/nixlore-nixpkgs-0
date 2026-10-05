From: "ArtifyCZ" <ArtifyCZ@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] netbsd.make: fix broken build for linux
Date: Mon, 05 Oct 2026 13:13:11 +0000
Message-ID: <565687.c5995173171@nixpkgs.nixlore.dev>
In-Reply-To: <565687@nixpkgs.nixlore.dev>
References: <565687@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/565687#issuecomment-5995173171
X-GitHub-Login: ArtifyCZ
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It seems the correct fix could probably be to undeclare `MAKE_NATIVE` for non-BSD platforms (or even non-NetBSD BSDs). Then there's no need for a patch to build it.

The reason I wasn't really considering that was because it is declared unconditionally by the Make's Makefile (in CFLAGS).

*It seems the update (probably) broke the build for macOS, though. Thankfully, I have a MacBook and it is building there right now (just build of dependencies takes a while, e.g., CVS export).*
