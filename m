From: "averms" <averms@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] samurai: fix darwin build by clearing LDLIBS
Date: Thu, 15 Oct 2026 21:42:55 +0000
Message-ID: <573015.c6202893791@nixpkgs.nixlore.dev>
In-Reply-To: <573015@nixpkgs.nixlore.dev>
References: <573015@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/573015#issuecomment-6202893791
X-GitHub-Login: averms
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> samurai uses `clock_gettime`, which requires `-l rt` when linking
on some operating systems to ensure that this interface is made
available. While it is a POSIX requirement to support this flag
(even if it's a no-op), some operating systems don't. If you get
an error about a missing `rt` library, you can build without it
by clearing `LDLIBS`.

yeah basically the problem is that POSIX mandates a c99(1) tool that accepts `-lrt` even if it's a nop. On macOS that tool exists and it has the POSIX-compliant behavior. But /usr/bin/clang and Nix's clang do not have that behavior of just ignoring `-lrt`.
