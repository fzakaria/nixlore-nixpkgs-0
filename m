From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] VM tests for Archlinux
Date: Tue, 17 Nov 2026 22:28:15 +0000
Message-ID: <589203.r5947684105@nixpkgs.nixlore.dev>
In-Reply-To: <589203@nixpkgs.nixlore.dev>
References: <589203@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/589203#pullrequestreview-5947684105
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It's pretty cool to see this being moved forward. Especially with a relatively familiar UI.

I haven't given this a deeply thorough review, but reading over how it's structured this looks pretty sensible to me.

While we've chatted yesterday on this already, I guess it makes sense to summarize my general stance here I came to the conclusion that developing this outside the test driver is sensible for now We've had a large influx of nice features, but I feel like it's getting time to consolidate & clean up: non-exhaustive list, but
 * the machine consolidation here seems pretty useful for when we need to expand scope, so we might work towards that
* the qemu-vm wrapper is a grown shell script that requires cleanup, I started this by porting the virtiofsd job-contro stuff to async python.
* I'm very intrigued by an async core, both the way we can implement timesout, but also to replace most of our "management" threads that are essentially watching subprocesses. I even have ideas for keeping backwards comapt with the current testScript to not have an insane migration path.
* Look into (finally) replacing the backdoor.

So yeah long story short I think it doesn't hurt to have its own codebase for this for the time being as something experimental or using the extensionn points of the test driver as @tfc does.
