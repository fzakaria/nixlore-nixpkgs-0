From: "bodby" <bodby@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] factor-lang: 0.101 -> 0.102; Switch to pcre2; mark old versions for removal
Date: Tue, 20 Oct 2026 14:31:44 +0000
Message-ID: <573955.c6293300383@nixpkgs.nixlore.dev>
In-Reply-To: <573955@nixpkgs.nixlore.dev>
References: <573955@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/573955#issuecomment-6293300383
X-GitHub-Login: bodby
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

My bad, first point was assuming multiple vocabs weren't detected properly. Docs also say `work/` isn't copied to the store.

Nothing gets cached because Factor is given a new `$out/lib/factor` and `installPhase` changes whenever any of the vocabs are modified. Would it not be possible to compile Factor with only upstream vocabs (let's call this `factor-base`) and handle extra vocabs differently? E.g. `FACTOR_ROOT` could be passed as an env var to a derivation whose build phase calls `factor-base` without overriding it. You wouldn't be modifying Factor itself then but it would still be given `vocabTree` through `FACTOR_ROOT` to compile.

I haven't gotten to using `deploy` yet. Not sure what I'm doing, and I don't know if `FACTOR_ROOT` works the way I understand...
