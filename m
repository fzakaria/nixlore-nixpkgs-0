From: "eclairevoyant" <eclairevoyant@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] signal-desktop: Add comment explaining expiration date
Date: Sun, 30 Aug 2026 22:54:39 +0000
Message-ID: <558172.r5062100634@nixpkgs.nixlore.dev>
In-Reply-To: <558172@nixpkgs.nixlore.dev>
References: <558172@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/558172#pullrequestreview-5062100634
X-GitHub-Login: eclairevoyant
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

> I noticed there was a SOURCE_DATE_EPOCH without explanation, so I'm adding a comment explaining the purpose.

That's not what it's for, it's used for reproducibility as per https://reproducible-builds.org/docs/source-date-epoch/, it just happens to be repurposed by the signal upstream to enforce that any builds will expire 90 days after the source-changed date. We in turn set that to match the upstream release date via

https://github.com/NixOS/nixpkgs/blob/d54c1af4af30728853c1387bddb8c180fd4beee9/pkgs/by-name/si/signal-desktop/update.sh#L12-L17

https://github.com/NixOS/nixpkgs/blob/d54c1af4af30728853c1387bddb8c180fd4beee9/pkgs/by-name/si/signal-desktop/update.sh#L32
