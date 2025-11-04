From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] First-class GitHub team reviews (reverted)
Date: Tue, 04 Nov 2025 21:30:48 +0000
Message-ID: <456481.c3488082903@nixpkgs.nixlore.dev>
In-Reply-To: <456481@nixpkgs.nixlore.dev>
References: <456481@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/456481#issuecomment-3488082903
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> * My idea for migrating the reviewers stuff to JavaScript is to integrate it into `labels.js` (soon to be renamed to `bot.js` or something). This will give us a few benefits for requesting reviews in general, such as being able to expire review requests, rotating through them over time, requesting reviews for already existing PRs after becoming owner/maintainer and so on. I have yet to think about how this interacts with this PR here, aka in which order to do things to make it easier overall. Please give me a few days to do so.

Here's a PR for the migration into the scheduled workflow: #458604.

The plan is to follow this up with a PR to use the maintainer map we had recently introduced in #456965 - and then extend the same concept to owners, too. TLDR: We will create an owner-mapping on the target branch, and will map that to the touched files in the scheduled run in the javascript code.

Once we do that, this changes the situation for team reviews fundamentally, I believe:
- We will *need* to check GitHub team membership in JavaScript, we can't rely on the Nix code to give us the answers for maintainer pings. Otherwise we can't deduplicate properly. I believe this is already the case for owners, too.
- Thus, I think, the requirement to have GitHub teams and Nixpkgs maintainer teams in sync actually vanishes.

I'll think about what that means for https://github.com/NixOS/nixpkgs/pull/450864, but in theory we could revert it - without affecting this PR here.

For this PR here, we should really follow through on #458604 and its follow-up, though.
