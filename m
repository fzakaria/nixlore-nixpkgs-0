From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Setting `meta.problems` cause eval CI to fail!
Date: Fri, 19 Jun 2026 18:38:14 +0000
Message-ID: <523712.c4753953184@nixpkgs.nixlore.dev>
In-Reply-To: <523712@nixpkgs.nixlore.dev>
References: <523712@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/523712#issuecomment-4753953184
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'd like to discuss and agree on the requirements of `meta.problems` use inside Nixpkgs in this issue instead of the various implementation PRs we have now.

Here's the two requirements that I had in my mind (and ideally they would've been clarified by RFC127, but they weren't)
1. We want to allow `hello.meta.problems.removal` for Nixpkgs packages
2. If `hello` has certain problem kinds (such as removal and deprecation), we don't want to allow it to be used as a dependency in Nixpkgs, because it would mean end-users have to live with problems caused by Nixpkgs

Based on this I created this PR: https://github.com/NixOS/nixpkgs/pull/533376 (also describes how the requirements can be tested)

From what I could investigate however, unfortunately my requirements are hard to achieve without either sacrificing evaluation checking of `hello` entirely (as done in the PR), or doing a second full evaluation. Could investigate further though, perhaps it's possible.

@jopejoe1 While your approach allows either requirement, it doesn't allow both at the same time.

CC @MattSturgeon
