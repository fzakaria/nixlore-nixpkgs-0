From: "chrjabs" <chrjabs@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cargo-valgrind: add rustc-1.88 suppressions
Date: Tue, 02 Dec 2025 11:18:42 +0000
Message-ID: <429035.c3601518987@nixpkgs.nixlore.dev>
In-Reply-To: <429035@nixpkgs.nixlore.dev>
References: <429035@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/429035#issuecomment-3601518987
X-GitHub-Login: chrjabs
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I just rebased this, but note that as is, this does _not_ work. The suppression I added fixed the problem for Rust 1.88, but now we're at Rust 1.91.1. I guess there is a similar issue to what had popped up with the older Rust version, but right now I don't have the time to dig into this further and generate the new needed suppression.

If somebody wants to look into this, I think I ran the cargo-valgrind testsuite locally with the rust version from nixpkgs master, and then somehow got output from valgrind about where exactly the leak was detected, which I then trimmed down to the content of the suppressions file, but I don't remember the details right now.
If nobody gets to this, I can give this another go in ~1.5 weeks.
