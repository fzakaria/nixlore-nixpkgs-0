From: "LRFLEW" <LRFLEW@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] auto-patchelf: Include transitive dlopen dependencies for musl
Date: Thu, 29 Jan 2026 07:09:17 +0000
Message-ID: <475746.c3815881718@nixpkgs.nixlore.dev>
In-Reply-To: <475746@nixpkgs.nixlore.dev>
References: <475746@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/475746#issuecomment-3815881718
X-GitHub-Login: LRFLEW
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I found this while trying to deal with an issue I had with the script. Two things I noticed about this patch:

1. Modifying the list `file_dependencies` inside a loop iterating through the list seems potentially dangerous. If you want to go that way, then changing the loop to one that loops over indexes (and checks the length each iteration) would be a lot less likely to cause issues.
2. ~~The change to `populate_cache()` seems unrelated to everything else in this PR. Is that an unrelated bug fix? Maybe it would be better to separate that into its own PR (or at least its own commit).~~ (On second review, I see what this is doing, and why it's relevant here, so ignore this.)
