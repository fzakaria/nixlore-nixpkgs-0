From: "jerith666" <jerith666@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] pfixtools: pcre -> pcre2
Date: Wed, 15 Jul 2026 00:53:46 +0000
Message-ID: <532824.c4975641308@nixpkgs.nixlore.dev>
In-Reply-To: <532824@nixpkgs.nixlore.dev>
References: <532824@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/532824#issuecomment-4975641308
X-GitHub-Login: jerith666
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I assume you check that this test actually is run and still works https://github.com/Fruneau/pfixtools/blob/master/tests/regexp.c#L132

No, I had no idea those tests existed!  :facepalm: 

I've pushed a new commit here that runs them.  That new commit comes first, because I've confirmed the same set of tests pass before and after this pcre2 change.

Here's the full glibc malloc error, mentioned in the commit message, from `tst-spf`, in case anyone wants to dig into it:

`Fatal glibc error: malloc.c:2610 (sysmalloc): assertion failed: (old_top == initial_top (av) && old_size == 0) || ((unsigned long) (old_size) >= MINSIZE && prev_inuse (old_top) && ((unsigned long) old_end & (pagesize - 1)) == 0)`
