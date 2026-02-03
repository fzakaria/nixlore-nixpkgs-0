From: "TomaSajt" <TomaSajt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] codex: 0.92.0 -> 0.111.0
Date: Tue, 03 Feb 2026 23:20:33 +0000
Message-ID: <486323.c3844330971@nixpkgs.nixlore.dev>
In-Reply-To: <486323@nixpkgs.nixlore.dev>
References: <486323@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/486323#issuecomment-3844330971
X-GitHub-Login: TomaSajt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

There was a similar issue in this PR: https://github.com/NixOS/nixpkgs/pull/445924

Not exactly the same, but similar: it was different on different systems for one reason, my theory being that on some systems the `tree.glob("**/Cargo.toml")` gave a different ordering of files.

We worked around it by deleting the Cargo.toml file that was acting up.

I didn't end up implementing it, but my plan for avoiding the issue was that we could do `sorted(tree.glob("**/Cargo.toml"))` which would prioritize paths that are not very nested.

In this PR's case, however, just sorting doesn't work either.
So your solution is more robust.
However, I think the sorting can still speed up checking the files a tiny bit, and it would at least be consistent.

So if we end up opening a separate PR, I think the sorting improvement should also be part of it.
