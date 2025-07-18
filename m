From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] .github/PULL_REQUEST_TEMPLATE: remove +1 footer
Date: Fri, 18 Jul 2025 11:22:55 +0000
Message-ID: <426306.c3089145229@nixpkgs.nixlore.dev>
In-Reply-To: <426306@nixpkgs.nixlore.dev>
References: <426306@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/426306#issuecomment-3089145229
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> It's arguably not effective, because people use reactions naturally to interact with PRs anyway.

Some data points on the question whether this hint is effective. This is only a very rough analysis, but here we go. All PRs sorted by :+1: reactions:
- With "pull requests you find important" in the body: https://github.com/NixOS/nixpkgs/pulls?q=is%3Apr%20%22pull%20requests%20you%20find%20important%22%20in%3Abody%20sort%3Areactions-%2B1-desc%20
- Without the above in the body: https://github.com/NixOS/nixpkgs/pulls?q=is%3Apr%20NOT%20%22pull%20requests%20you%20find%20important%22%20in%3Abody%20sort%3Areactions-%2B1-desc

Some stats (with / without):
- Max: 184 / 95
- 25th: 34 / 22 (bottom of first page)
- Total number of PRs: 107812 / 267819

(it's hard to do stuff like median / mean or whatever with that many pages, but only being allowed to fetch the first 10k items...)

Filtering only those with at least one reaction of any kind:
- With: https://github.com/NixOS/nixpkgs/pulls?q=is%3Apr%20%22pull%20requests%20you%20find%20important%22%20in%3Abody%20sort%3Areactions-%2B1-desc%20reactions%3A%3E1
- Without: https://github.com/NixOS/nixpkgs/pulls?q=is%3Apr%20NOT%20%22pull%20requests%20you%20find%20important%22%20in%3Abody%20sort%3Areactions-%2B1-desc%20reactions%3A%3E1

Stats:
- Total Number: 15199 / 17650
- Percentage from total above: 14.1 % / 6.6 %

I'm not sure how much this data helps at all, because there are certainly some factors that come into play, that I didn't take into consideration:
- Some very old PRs didn't even have the *ability* to react, I think. According to the link in the footer itself, this feature was only introduced in 2016. This only affects ~ 10k PRs, I think, so probably not a big effect.
- Newer PRs have the footer, older PRs don't. But newer PRs are also exposed to a bigger user-base, because nixpkgs has been growing a lot in the last couple of years. That means we should also expect *a lot* more reactions, just because of that.
- Newer PRs had less time to collect reactions. Older PRs should have more reactions over time.

To look at the time effect in more detail, only PRs with the footer (with reaction / total / %):
- January 2024: 693 / 3805 / 18.2 %
- February 2024: 674 / 3483 / 19.4 %
- March 2024: 733 / 4016 / 18.3 %
- [...]
- January 2025: 800 / 4433 / 18.0 %
- February 2025: 783 / 4032 / 19.4 %
- March 2025: 858 / 8004 / 17.9 %

This is "creation date" and without PRs for r-ryantm, because it only added the footer later.

Hmm, looks like the time factor doesn't play too much of a role.

This is certainly not a statistically valid analysis *at all*, but overall I'd say that the data *does not support the claim that the footer is ineffective*.
