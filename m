From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] First-class GitHub team reviews (reverted)
Date: Sat, 01 Nov 2025 10:40:47 +0000
Message-ID: <456481.c3476181367@nixpkgs.nixlore.dev>
In-Reply-To: <456481@nixpkgs.nixlore.dev>
References: <456481@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/456481#issuecomment-3476181367
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I now committed a working JS version of the script as mentioned above, but can you help me integrate it? In particular I'd just like to have a buildable derivation for `ci/github-script` that produces a runnable `result/bin/github-script` executable for the `run` script. This will make it very easy to swap out calls to `request-reviewers.sh`.

I believe that a "runnable github-script" thing is fundamentally the wrong thing. We'll want to run this with `actions/github-script` - the local wrapper is just something for development, but we don't even try to replicate the upstream environment 100%.

I didn't look at the script you wrote in full detail, yet, but two notes:
- I'm pretty sure that https://github.com/NixOS/nixpkgs/pull/457503 should help a lot with the integration problems you're facing. I'll likely add 1-2 more commits.
- My idea for migrating the reviewers stuff to JavaScript is to integrate it into `labels.js` (soon to be renamed to `bot.js` or something). This will give us a few benefits for requesting reviews in general, such as being able to expire review requests, rotating through them over time, requesting reviews for already existing PRs after becoming owner/maintainer and so on. I have yet to think about how this interacts with this PR here, aka in which order to do things to make it easier overall. Please give me a few days to do so.
