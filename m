From: "scvalex" <scvalex@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/zswap: init module
Date: Sat, 04 Apr 2026 11:01:47 +0000
Message-ID: <470366.c4186943044@nixpkgs.nixlore.dev>
In-Reply-To: <470366@nixpkgs.nixlore.dev>
References: <470366@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/470366#issuecomment-4186943044
X-GitHub-Login: scvalex
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

FWIW I copied this module onto 25.05, deployed it to one of my servers, and it works fine.

I've been reading about zswap all week and the defaults in the module seem reasonable to me.

>  so what made you put it in boot.zswap.*?

I am not the author, but I'm going to guess the answer to that is that "enabling zswap" is practically adding a bunch of settings to `boot.kernelParams`.  So, from an implementation standpoint, this looks like a boot thing.

From a user's perspective, I think these `zswap` options should be siblings of `zramSwap`, so they should be at the top level.
