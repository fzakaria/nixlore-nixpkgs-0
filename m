From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: CI: Automatically notify/request review of maintainers for dependents affected by the addition of knownVulnerabilities
Date: Sat, 30 Aug 2025 10:25:13 +0000
Message-ID: <438368.c3239173525@nixpkgs.nixlore.dev>
In-Reply-To: <438368@nixpkgs.nixlore.dev>
References: <438368@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/438368#issuecomment-3239173525
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Maybe a heuristic: if there’s fewer than _n_ packages being dropped, add the maintainers to the ping list, otherwise don’t bother?

With #422380 and https://github.com/Mic92/nixpkgs-review/issues/554 in mind, my ideal dream solution would look something like this:
- Each potentially relevant maintainer gets a different score.
- If "your" package is touched directly, you have a higher score.
- If your package is further down the dependency chain, you have a lower score, depending on the "distance" to the actual change involved.
- We ping a certain number of maintainers for *review*, according to score.
- Optional: We additionally ping *all relevant maintainers* after the PR has been merged. Not for review, but to let them know that "package X has been removed".
