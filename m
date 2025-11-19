From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: git.hq.sig7.se blocks connections due to overly strict rate limits
Date: Wed, 19 Nov 2025 21:40:56 +0000
Message-ID: <463147.c3554741520@nixpkgs.nixlore.dev>
In-Reply-To: <463147@nixpkgs.nixlore.dev>
References: <463147@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/463147#issuecomment-3554741520
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Define "abusing", hydra is not abusing things. I would define claude as abusing when they scrape 10 links per second and the service even goes down because of that. Unless there is a build failure, hydra is likely downloading this once per staging.

When we are creating and merging PRs, the GitHub CI is evaluating things for all major 4 platforms for every push. So we may pull this repo a few times (like 10) within a short time frame. Which is also reflected in the logs. This does not define as "abusing", for that we would need to pull the repo in a timeframe of an hour more like 100 times of that.

The logs you posted are really old and may not really be related to what we do. 

I think we can set meta.hydraPlatforms to an empty list to prevent hydra from building the packages but then pull request review, especially when things like https://github.com/Defelo/nixpkgs-review-gha , would be still red and show spurious failures. Maybe we just mark the package as unfree if the firewall rules are that restrictive.
