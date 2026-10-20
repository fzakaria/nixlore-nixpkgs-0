From: "spacefrogg" <spacefrogg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] factor-lang: 0.101 -> 0.102; Switch to pcre2; mark old versions for removal
Date: Tue, 20 Oct 2026 14:54:05 +0000
Message-ID: <573955.c6293792250@nixpkgs.nixlore.dev>
In-Reply-To: <573955@nixpkgs.nixlore.dev>
References: <573955@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/573955#issuecomment-6293792250
X-GitHub-Login: spacefrogg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> My bad, first point was assuming multiple vocabs weren't detected properly. Docs also say `work/` isn't copied to the store.

`work/` is empty. There is no use for copying it into the store in Nixpkgs.

> Nothing gets cached because Factor is given a new `$out/lib/factor` and `installPhase` changes whenever any of the vocabs are modified.

You are confusing the Factor which is deploying your application and the application itself (which is also a stripped-down Factor VM). The compilation that you see happening is booting your Factor installation and deploying your application's vocab.

Generally, the Factor VM and the `factor.image` don't get rebuilt when you add vocabularies. The extra vocabularies just exist for loading but they are not part of the image that gets run, when starting Factor. (This means, in turn, that you cannot modify vocabs that are already compiled into the `factor.image` via `buildFactorApplication`.)

> Would it not be possible to compile Factor with only upstream vocabs (let's call this `factor-base`) and handle extra vocabs differently?

That's what is already currently done. Please come up with an actual example that shows that Factor is rebuilt when using `buildFactorApplication` or `buildFactorVocab`. I believe this is a misconception on your side.

> E.g. `FACTOR_ROOT` could be passed as an env var to a derivation whose build phase calls `factor-base` without overriding it.

All of this is already solved. What are you *actually* trying to do? Maybe, I can help you doing it or we find out what is currently missing.
