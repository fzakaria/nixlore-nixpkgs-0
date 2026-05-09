From: "dtomvan" <dtomvan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lib.filesystem.listFilesRecursiveCond: init
Date: Sat, 09 May 2026 16:34:35 +0000
Message-ID: <481379.r4258044990@nixpkgs.nixlore.dev>
In-Reply-To: <481379@nixpkgs.nixlore.dev>
References: <481379@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/481379#pullrequestreview-4258044990
X-GitHub-Login: dtomvan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks for this! Diff LGTM, could use some tests maybe, but I suppose it's trivial enough, given that `listFilesRecursive` also doesn't have any tests.

> In a future PR, I'd like to land some of these performance improvements to the normal listFilesRecursive, and compare that to https://github.com/NixOS/nixpkgs/pull/449744#issuecomment-3383857304 by philip to see what's faster.

I think `listFilesRecursive`, if it turns out to be faster, could even be implemented as `listFilesRecursive = listFilesRecursiveCond (_: true);`?
