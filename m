From: "numinit" <numinit@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] androidenv: fix 'latest' where SDK level is not an int
Date: Wed, 24 Dec 2025 00:22:39 +0000
Message-ID: <470569.c3688268435@nixpkgs.nixlore.dev>
In-Reply-To: <470569@nixpkgs.nixlore.dev>
References: <470569@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/470569#issuecomment-3688268435
X-GitHub-Login: numinit
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@limwa I fixed this in #473517. See my comments there.

FWIW, it's questionable how much 'latest' we actually need to care about because we can get the very latest if we need with the "latest" alias, and the point releases in between API levels are kind of unnecessary to care about for API level ranges. If people really need them, they can specify them in platformVersions but 'latest' should be okay in general.

Note: What I _didn't_ do is take the very latest if numLatestPlatformVersions > 1, but if there would be exactly one version and it's the latest, then I do. I don't think we need to care about the intermediate (quarterly) releases in the case where there are more than one selected by the user, because when Google updates, the latest will no longer be the latest and they'd be downgraded to (e.g.) 36.0 from 36.1.

As a real example, if the user says 35 to "latest" we should pick "35" "36.0" instead of "35" "36.1" for consistency. When Google comes out with 37, it would then be "35" "36.0" "37.0" because there's no indication of what the "latest" 36 is without extra work right now.

Note that another change to take the latest for each intermediate version (maybe based on the groupBy code I previously had) would be welcome to make it even more consistent. I think we would need an additional flag for whether we should take the earliest or the latest though, since some people may have Gradle plugins that don't support the latest. See #472561 for where someone ran into that - we can't just take the latest point release unless people ask for it.
