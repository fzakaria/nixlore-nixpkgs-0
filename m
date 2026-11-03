From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] cacert: Split blocklist option into `caCertificateBlocklistFailOnNonMatching` and `caCertificateBlocklistIgnoreNonMatching`
Date: Tue, 03 Nov 2026 13:34:40 +0000
Message-ID: <581985.r5753071671@nixpkgs.nixlore.dev>
In-Reply-To: <581985@nixpkgs.nixlore.dev>
References: <581985@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/581985#pullrequestreview-5753071671
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

So, in general I think that's a fair approach moving forward.

That being said, one question for my own understanding: the eMudhra mitigation was applied via the module system before the cacert update landed such that people didn't have to await the staging cycle (16ac0cd8f4ebfa760f843348bb8c6d5037ea0333, revert in f903b88037954e42a165c27b686201c2f242ae28).

Now, reflecting on the discussion I do see your point of stuck security updates being bad and especially on stable moving forward should(tm) instead always be possible.

I'm asking this question because that might be a reason to give a stronger recommendation for end-users to prefer the failing option and make the non-failing one a "you have to know what you're doing" thing (honestly, I'm not sure if beginner-me would have been able to reasonably verify such a change).
