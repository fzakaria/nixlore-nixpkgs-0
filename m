From: "rhendric" <rhendric@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] lib/tests/strings.sh: accept Nix and Lix error wording
Date: Wed, 14 Oct 2026 23:18:20 +0000
Message-ID: <574183.r5525979637@nixpkgs.nixlore.dev>
In-Reply-To: <574183@nixpkgs.nixlore.dev>
References: <574183@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/574183#pullrequestreview-5525979637
X-GitHub-Login: rhendric
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Perhaps we should remove the regex altogether; the fact that Nix fails is more important than the error message it emits, and that would make the test more future-proof.

If writing unit tests that check error conditions requires one to verify those tests under both Nix and CppLix, I'm going to be marginally less likely to write such tests. But as long as we (NixOS/nixpkgs) consider CppLix to be supported as a ‘tier-one’ implementation, we may as well enforce it.

I question the wisdom of continuing this support, but that's a much bigger conversation, and we probably haven't yet encountered enough pebbles like this to offset the value of having an alternate implementation our infra can flip to when it's useful to us. Someone should be accumulating these pebbles, though. Not sure who; maybe @NixOS/nixpkgs-ci?
