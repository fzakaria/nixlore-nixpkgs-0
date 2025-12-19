From: "Naxdy" <Naxdy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: linphonePackages.linphone-desktop: build failure on linux-x86_64
Date: Fri, 19 Dec 2025 11:31:29 +0000
Message-ID: <470112.c3674715464@nixpkgs.nixlore.dev>
In-Reply-To: <470112@nixpkgs.nixlore.dev>
References: <470112@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/470112#issuecomment-3674715464
X-GitHub-Login: Naxdy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

After having had some time to investigate this, I don't think there's anything we can do right now.

While BC does have a [GitHub mirror](https://github.com/BelledonneCommunications/linphone-sdk) of their monorepo, and several of their other repos, not everything they have on their GitLab is mirrored on GitHub, including their forks of third-party libraries like `soci`.

So, while we can reliably fetch _most_ things from GitHub, we still need to get at least _some_ core components from their GitLab, which at the time of writing is down entirely (connection requests in my web browser are timing out).

I think the only reason we noticed the issues with the `linphone-sdk` derivation is because the fetcher has more potential points of failure due to all the submodules. But right now, even the source fetcher for e.g. `bc-soci` fails due to timeout.

I'll keep an eye on their GitHub and see if they decide to mirror more of their repos, as well as their GitLab to see if they manage to overcome what I assume to be a barrage of AI scrapers (they don't have any bot protection like Anubis afaict).
