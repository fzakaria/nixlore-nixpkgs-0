From: "corngood" <corngood@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] cygwin-dll-link: improvements from testing on native cygwin
Date: Tue, 10 Feb 2026 01:41:27 +0000
Message-ID: <476301.c3874840987@nixpkgs.nixlore.dev>
In-Reply-To: <476301@nixpkgs.nixlore.dev>
References: <476301@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/476301#issuecomment-3874840987
X-GitHub-Login: corngood
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> since PR #431820 my preference was for DLLs in `lib`, but with symlinks placing them next to `bin`, so we have less per-platform variation.

This is still $lib/bin, rather than $bin/bin.  The big difference between $lib/bin and $lib/lib is that things can be found during builds with $PATH.

For example, if you link something against libfoo.dll.a and run it in checkPhase, it'll either need cygfoo.dll in $PATH, or it'll need symlinks next to your test executable.  Patching stuff like that in the middle of builds tends to be painful.

In cross-compilation we take advantage of the same thing and use HOST_PATH to find cygwin dlls for linking.
