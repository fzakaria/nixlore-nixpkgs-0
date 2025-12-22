From: "DieracDelta" <DieracDelta@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] polar-bookshelf1: move to live src on sourceforge
Date: Mon, 22 Dec 2025 16:14:50 +0000
Message-ID: <473054.c3682769272@nixpkgs.nixlore.dev>
In-Reply-To: <473054@nixpkgs.nixlore.dev>
References: <473054@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/473054#issuecomment-3682769272
X-GitHub-Login: DieracDelta
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I must say this makes me feel very uncomfortable.

I am sorry! It is important to me to ensure the changes I am making are good. 

> Other reviewers may assume that you have rebuilt and merge them

I will do a pass over the existing PRs, and post a comment that I have been able to successfully build each. I hope this will rectify the situation at least somewhat.

This won't be able to catch typo mistakes by me like forgetting to do `# Converted to throw` instead of `# Added`. But at least I will be able to confirm the package will build.

> This is extremely inefficient. 

+1

 How can I improve here? Some ideas:

- Push everything into a really large PR instead of small PRs. I had requests to split up the PRs: (like https://github.com/NixOS/nixpkgs/pull/471180). It sounds like I've gone too far in the direction of splitting up the PRs. What would a good size be?
- I could post output showing that I have built the PR with no substituters. I don't think this helps as a reviewer, because I think you'd still want the package to be built..
- Introduce some automation bot that will build my PRs from scratch and post results. Maybe like a fork of nixpkgs-review that has a flag that adds `--substituters ""`? Then the reviewer could batch nixpkgs-review a set of these individual PRs. Would this be better on your end?
- Keep the small PRs, but also cherry pick all the individual PRs onto a "mass" PR sort of like #471180, and nix build that.

WDYT? I'm new to contributing anything major to nixpkgs, so I do really appreciate the feedback.
