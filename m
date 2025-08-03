From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [WIP] ubootAppleM1: init at 2025.07
Date: Sun, 03 Aug 2025 11:43:48 +0000
Message-ID: <430267.c3148366497@nixpkgs.nixlore.dev>
In-Reply-To: <430267@nixpkgs.nixlore.dev>
References: <430267@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/430267#issuecomment-3148366497
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > No, this defconfig is used for M1 **and M2** in downstream U-Boot. It's not obvious, and it will end up in bug reports.
> 
> But the attribute is called `ubootAppleM1`… What users are you expecting to be skilled enough to even attempt to put together an AS boot setup rather than using nixos-apple-silicon, but then be confused enough about the difference between M1 and M2 to file bug reports about it?

I'd expect everything :-D I'd expect most people doing bringup to not be blocked much by not having this trivial `buildUBoot` call with that defconfig. I'd expect users that didn't do a lot of research to expect this attribute to do things it's not doing, and this ending up in bug reports.


> > There's a distinction between "lacking some optional features" and "lacking basic functionality and considered unusable by downstream" ("you need downstream", as per [#430267 (review)](https://github.com/NixOS/nixpkgs/pull/430267#pullrequestreview-3081195235)).
> 
> I don't see "you need downstream" in the logs you linked. They say "It works, but", and all the buts are about M2 or multiple installations, which are things that plenty of users don't need.

Yes, the exact quote is "Generally, if you're using an M2 or want to install multiple linux oses you need downstream".

We don't have control over whether users have multiple OSes installed or not. We don't have control over whether they expect it to work on M2, because that's what the downstream one did.

This PR simply throws something without any guidance / warning signs etc into nixpkgs, which isn't usable on its own without some glue code either. People actively need to plumb it together, and I can see a lot of possibilities on how this will do the wrong thing. Which is why I expressed the desire to it be not put in here, but rather wait until M2 and multiple OS support is upstreamed. My opinion on this didn't change, I don't think this is a net bonus. You're free to dismiss the negative review and merge it as-is of course.
