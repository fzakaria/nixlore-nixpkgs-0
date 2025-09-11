From: "MattSturgeon" <MattSturgeon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ci/eval: fix local full eval
Date: Thu, 11 Sep 2025 16:56:12 +0000
Message-ID: <442035.c3281883360@nixpkgs.nixlore.dev>
In-Reply-To: <442035@nixpkgs.nixlore.dev>
References: <442035@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/442035#issuecomment-3281883360
X-GitHub-Login: MattSturgeon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > I have never had good experiences with `lib.toDerivation`, which reliably fails for me with `error: expression did not evaluate to a valid derivation (no 'drvPath' attribute)`.
> 
> Yes, that would probably happen when trying to instantiate (?) that thing, I guess. It's just a dummy derivation that this function creates, not a "real" one.

In this case we only use the "derivation" to get its outPath,  so it should be fine that it's a fake derivation.

Although this makes me wonder (again) if we should explicitly use the stringified derivation (i.e. the in-store path) rather than a real/fake derivation attrset?

It feels like we're relying on the assumption that we'll only use the stringified derivation later in the expression. So making that explicit early on feels like a good move.
