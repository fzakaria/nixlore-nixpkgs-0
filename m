From: "me-and" <me-and@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: tests.fetchgit.dumb-http-signed-tag
Date: Fri, 29 May 2026 10:40:17 +0000
Message-ID: <426056.c4574001850@nixpkgs.nixlore.dev>
In-Reply-To: <426056@nixpkgs.nixlore.dev>
References: <426056@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/426056#issuecomment-4574001850
X-GitHub-Login: me-and
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Right, the reason we can't use a GitHub repository for this is GitHub doesn't support the "dumb" HTTP(S) Git interface per https://github.blog/news-insights/the-library/git-dumb-http-transport-to-be-turned-off-in-90-days/.

I can see several possible next steps here:

1. Decide we don't care enough to do anything right now, close this issue.  That's probably the default.
2. Remove the test and effectively downgrade Nixpkgs' support for the dumb Git protocol: we're not going to deliberately break it, but we're not going to notice if it breaks either, and whether any breakages get fixed depends on whether anyone notices and anyone cares.
3. Remove the test and formally deprecate and disable Nixpkgs' support for the dumb Git protocol. I can't see an obvious way to do this: I can't immediately find a config option in Git to disable the dumb protocol on the client side.
4. Rewrite the test to no longer rely on external / untrusted infrastructure.  The best way I can think of to achieve that would be to replace this test with a NixOS-based test that spins up a pair of VMs, one to run a Git server restricted to the dumb transport, and the other to run a client to actually do the clone.
