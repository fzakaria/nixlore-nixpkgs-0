From: "amarshall" <amarshall@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/frigate: Add preCheckConfig
Date: Tue, 02 Sep 2025 01:25:58 +0000
Message-ID: <433539.c3243512488@nixpkgs.nixlore.dev>
In-Reply-To: <433539@nixpkgs.nixlore.dev>
References: <433539@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/433539#issuecomment-3243512488
X-GitHub-Login: amarshall
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`preCheckConfig` is based on prior art from the bird (as `preCheckConfig`) and nftables (as `preCheckRuleset`) modules. If we change here to `checkConfig.preCheck`, it would be backwards-incompatible but also somewhat inconsistent within Nixpkgs. Those are, afaik, the only two such usages within Nixpkgs (searching for `precheck`), so it wouldn’t be too much to change them to be consistent.

However that would, of course, be backwards-incompatible there as well, and my concern is that there are *a lot* more `checkConfig` options, and if the precedent is to nest then anytime one needs something akin to `preCheckConfig` then a backwards-incompatible change needs to be made. The change could be done in a compatible way, I think, but I wonder if it’s worth it?
