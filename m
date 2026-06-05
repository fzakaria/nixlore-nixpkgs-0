From: "shymega" <shymega@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] opensearch-dashboards: init at 3.8.0
Date: Fri, 05 Jun 2026 20:24:23 +0000
Message-ID: <496303.c4635233806@nixpkgs.nixlore.dev>
In-Reply-To: <496303@nixpkgs.nixlore.dev>
References: <496303@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/496303#issuecomment-4635233806
X-GitHub-Login: shymega
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> @shymega two things: disabling stripping for the package lowers the build time from 5 to ~1 minute: [7ca3391](https://github.com/NixOS/nixpkgs/commit/7ca3391a1adf1f20477da1cb85cc01b5d68559bc) this is my proposal for a vm test: [7362413](https://github.com/NixOS/nixpkgs/commit/73624137ada5d38ead598c979143a4e2fa3b5765) . the test starts up opensearch, pushes some messages and ensures that opensearch-dashboards correctly replays the data. the test removes the security dashboard from the package, maybe it makes sense to have this as a build option - at least in our environment we also run opensearch-dashboards without security dashboard so this would also be our use case. If this is not wanted then at least we should document how the security could be disabled.

Hi @makefu 

The VM test is interesting. I think maybe it might be worth doing that in a follow-up PR, once we can establish a balance in security.

As for disabling stripping.. it's tempting, but I feel  we should keep it enabled. Build time will vary between all hosts, and given this is in Nixpkgs, and therefore Hydra, and it'll be pulled from the cache, it feels like overkill to disable stripping.
