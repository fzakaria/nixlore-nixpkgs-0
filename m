From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] First-class GitHub team reviews (reverted)
Date: Wed, 29 Oct 2025 19:16:41 +0000
Message-ID: <456481.c3463424287@nixpkgs.nixlore.dev>
In-Reply-To: <456481@nixpkgs.nixlore.dev>
References: <456481@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/456481#issuecomment-3463424287
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> * We will need to see how to deal with #450864, which currently changes the social contract of Nixpkgs massively, imho.

I guess you mean https://github.com/NixOS/nixpkgs/pull/450864#issuecomment-3460350766 (I suggest opening a new issue), but this PR just depends on the fact that GitHub teams have the same members as the linked `lib.teams`, so it won't be affected even if the process or syncing is flipped around in the future.

> * This introduces a lot of new bash code, which is against our [policy](https://github.com/NixOS/nixpkgs/blob/master/ci/README.md#github-specific-code) on new CI code.

I already complained in https://github.com/NixOS/nixpkgs/pull/456341#issuecomment-3455269098, but I concur that it makes sense for the policy as worded to apply here. I'm not very happy about it because most of the code was already written before the policy existed, and I assumed it wouldn't apply because no new scripts are created and all the review requesting code is written in bash right now.

How about this as a compromise: I'll try to rewrite the `request-reviewers.sh` script (which contains the most changes) in JS, but everything else will be left as bash for this PR.
