From: "mdaniels5757" <mdaniels5757@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] ci: make reviews sticky; ci/github-script/check-target-branch: do not "Request changes", add exemptions
Date: Mon, 26 Jan 2026 22:33:54 +0000
Message-ID: <483828.c3802075896@nixpkgs.nixlore.dev>
In-Reply-To: <483828@nixpkgs.nixlore.dev>
References: <483828@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/483828#issuecomment-3802075896
X-GitHub-Login: mdaniels5757
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> The core change is that GitHub will now only comment on the PR instead of requesting changes.

This is correct, but I should emphasize that it will only comment instead of requesting changes for the check-target-branch job. 

The others are fine; it's just necessary to change that one because Bad Things happen if there are multiple active "request changes" reviews from the same user at the same time, and it happens that at most one of the other jobs can request changes at once (because prepare always happens before commits).

Why not change the others too? For commits, reviewing the diff, dismissing the review and merging anyways is totally expected, so switching to making CI red would be a bad idea. For prepare, there's no real reason not to, but also no real reason to, because there's no issue of concurrent requested changes.

Also, I assume you noticed this, but for avoidance of doubt: it's a "review" with state "COMMENTED", not a "review comment" or "comment", both of which are totally separate GitHub entities and APIs. 😭 

> When Wolfgang and I dreamed up this request review workflow, we actually started with having a box on the comment that, when checked by anybody, would then dismiss the PR programmatically.

Ooh, that's cool!

I don't think it would help with the problem if there were multiple "Request Changes" reviews on the same PR from the same user, though: when one is dismissed via the API (a) the PR is unblocked, (b) the review that was dismissed via the API moves to the "DISMISSED" state, and (c) the other reviews still have the "CHANGES_REQUESTED" state. (This is the same as with the UI, except with the extra bonus that the UI will select (possibly at random??) one review to move to the "DISMISSED" state, and still leave the others.)
