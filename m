From: "drupol" <drupol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] treefmt.withConfig: use `runCommand` in place of `runCommandLocal` in `check` drv
Date: Mon, 28 Sep 2026 05:14:03 +0000
Message-ID: <567337.c5863904235@nixpkgs.nixlore.dev>
In-Reply-To: <567337@nixpkgs.nixlore.dev>
References: <567337@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/567337#issuecomment-5863904235
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I have been thinking about this a bit more, and I wonder if we're solving the problem at the wrong level. I am unsure now. Let me try to summarise the issue as I see it.

The `project` repo input is inherently a moving target: touching pretty much anything under it changes the derivation, so a cache hit for the actual `treefmt` check is unlikely in normal development.

That is fair, and it makes the argument for `runCommandLocal` quite reasonable, less or more.

However, what still bothers me is that whenever the check has to run, we also need to materialise the whole formatter toolchain (`treefmt`, `prettier`, `nixfmt`, `deadnix`, `statix`, `pedantix`, etc...). Those dependencies themselves don't ever change.

So perhaps instead of trying to make the *check derivation* more cache-friendly, we should make the formatter environment an explicit, independently cacheable derivation.

Obviously I wouldn't want to maintain that package list manually. What I'm wondering is whether we could derive it from the `treefmt.programs` configuration itself (e.g., collect the enabled formatters' `treefmt.programs.<formatter>.package` values).

That would separate the 2 things that currently have very different invalidation characteristics:

- the project source, which changes all the time and it's fine to rebuild `treefmt-check`
- the formatter toolchain, which changes comparatively rarely and we should make it right

So perhaps the right direction is not actually changing `runCommandLocal` at all, but making the toolchain an explicit derivation whose lifetime/cacheability **is not tied to the project source**.

Thinking out loud here: does that sound like a more sensible direction?
