From: "Sighery" <Sighery@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] age: 1.3.2 -> 1.4.0
Date: Wed, 02 Dec 2026 15:37:52 +0000
Message-ID: <596128.c7350653541@nixpkgs.nixlore.dev>
In-Reply-To: <596128@nixpkgs.nixlore.dev>
References: <596128@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/596128#issuecomment-7350653541
X-GitHub-Login: Sighery
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Hm, probably a good idea. Perhaps we should also reconsider whether to backport this due to potentially breaking stuff or whether we prioritize security here...

I haven't looked at the commit history to check if there were any security fixes, but judging solely from the release notes, all the fixes mentioned could be considered at best _hardening_. None involved execution or any kind of exploits other than perhaps causing crashes.

Meanwhile the switch to post-quantum keys and immediate deprecation of classical keys is a pretty major change. Granted, PQ support has been available since 1.3.0, and even now it will still process classical keys (just throw a bunch of warnings while doing so), and you can still generate classical keys (assuming you read the manpage and found the flag, it's not in the README). But I assume most people (especially those only indirectly relying on Age through sops-nix/Agenix/nix-secrets) are not super up to date and might not even know PQ keys were supported, or how to migrate their classical keys to PQ keys.

Personally, if it breaks other packages, I wouldn't backport it, but I am not a maintainer nor committer, so my opinion is informative at best. Regardless, I think it would be a good idea to mention it in the release notes, as well as link to https://age-encryption.org/pq-warning for more information. Sadly they don't seem to have written a step-by-step migration guide.
