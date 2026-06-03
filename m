From: "LRFLEW" <LRFLEW@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] OpenRCT2: Allow Overriding Asset Sources
Date: Wed, 03 Jun 2026 02:11:21 +0000
Message-ID: <527361.c4608508504@nixpkgs.nixlore.dev>
In-Reply-To: <527361@nixpkgs.nixlore.dev>
References: <527361@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/527361#issuecomment-4608508504
X-GitHub-Login: LRFLEW
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> While we're cleaning it up, can you throw in a strictDeps and __structuredAttrs as well?

Done. I tested the change locally, and it seems to work fine.

> The other big thing I'd like to get working is Darwin support, but I don't have any Darwin machines to test the build. Would you happen to have one?

Unfortunately, the only mac I have on-hand is a little too old to really use as a reasonable test machine (it's an older intel MBP running macOS 10.14). I might be able to borrow one, but also it's not really a priority for me personally. I'm also not 100% sure how it would work (namely with the app bundle vs command line build types), and don't particularly want to block this change on figuring all that out.

> Additionally, do you know if we should include the replays.zip from the assets in the derivation

There shouldn't be much benefit to it. As the readme for the replays repo says, it's "used for testing," and not really useful for end-users. We could *maybe* add it to the assets attrset, but it probably shouldn't be fetched by default, and isn't really useful unless we add a build tests step to the derivation (which should probably be its own PR).

> is there any value with including OpenLauncher in nixpkgs? (I've never used it.)

Maybe? It probably wouldn't be all that useful for NixOS (at least not without a FHS env setup), since it's for downloading pre-built binaries, but I could see it being useful for non-nixOS linux (or macOS). It's something I'd have to do more research about, though.
