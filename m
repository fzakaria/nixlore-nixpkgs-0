From: "me-and" <me-and@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Update Request: git 2.51.2 -> 2.52.0
Date: Sat, 29 Nov 2025 17:25:37 +0000
Message-ID: <465178.c3591819958@nixpkgs.nixlore.dev>
In-Reply-To: <465178@nixpkgs.nixlore.dev>
References: <465178@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/465178#issuecomment-3591819958
X-GitHub-Login: me-and
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Of course -- I didn't intend to imply that it shouldn't be fixed upstream, sorry. Do we want to skip 2.52.0 (and any other releases before the test is fixed upstream) entirely in the meantime though?

No, I don't think there's a need to skip 2.52.0. The workflow I'm expecting to follow is:

1. Submit the obvious trivial patch for this upstream.
2. Add that patch -- downloaded from one of the mailing lists -- to Nixpkgs as part of updating to 2.52.0.
3. Upstream will probably have some discussion about whether to just take this patch or make some more fundamental change to this test, and once that eventually resolves, whatever solution they pick will probably stop our patch applying cleanly, indicating we can safely remove it.

My aim is just to avoid having the local workaround be a local workaround that hangs around forever because either nobody gets around to reporting it upstream so it never gets fixed, or it does get fixed upstream but there's no indication that our workaround should be removed, as would be the case for just skipping the test.

(I expect there's a bunch of patches and skips and so forth in our current Git derivation definitions that are now redundant and/or should be reported upstream but nobody has ever done that. Fixing that issue is clearly a bigger project, but I don't want to make things worse in that regard.)
