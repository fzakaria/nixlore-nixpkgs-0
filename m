From: "caniko" <caniko@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] unified-memory-framework: fix check phase
Date: Mon, 26 Oct 2026 16:12:29 +0000
Message-ID: <578908.c6420972351@nixpkgs.nixlore.dev>
In-Reply-To: <578908@nixpkgs.nixlore.dev>
References: <578908@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/578908#issuecomment-6420972351
X-GitHub-Login: caniko
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@Skyb0rg007 Good catch, I hadn't hit that one yet. I pulled your fix into this PR with you as co-author, and dropped the intel-llvm Sphinx change since #578539 already has it.

I also sent it upstream as oneapi-src/unified-memory-framework#1621. Running the file tests 30 times with `ctest -j16` crashed on their `main` (segfault and bus errors) and passed every time with the fix, so once that lands we can switch to a fetchpatch.
