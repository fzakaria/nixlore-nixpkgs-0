From: "h7x4" <h7x4@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] nixos/php-fpm: socket activate all units
Date: Fri, 23 Jan 2026 05:09:55 +0000
Message-ID: <481526.c3788282690@nixpkgs.nixlore.dev>
In-Reply-To: <481526@nixpkgs.nixlore.dev>
References: <481526@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/481526#issuecomment-3788282690
X-GitHub-Login: h7x4
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I added an escape hatch to run php-fpm normally, as well as nixos tests for both the "restarting with a new user" scenario as well as the non-socket-activated scenario.

I think I will try to search around github and possibly other forges that let me grep for code, to see if I can find any out-of-tree examples where this would break.

There is still the issue of ACL though, but maybe it's fair to just note somewhere that it doesn't work with socket activation, so if you need it you will have to opt out? Possibly also a warning or an assertion in the module. It could be fixed with post-start setfacl, but I feel like it's too much of an ugly hack.
