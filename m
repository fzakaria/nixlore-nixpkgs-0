From: "DieracDelta" <DieracDelta@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] treewide: use tags instead of rev, remove unnecessary string interpolation
Date: Tue, 30 Dec 2025 03:44:15 +0000
Message-ID: <473846.c3698220986@nixpkgs.nixlore.dev>
In-Reply-To: <473846@nixpkgs.nixlore.dev>
References: <473846@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/473846#issuecomment-3698220986
X-GitHub-Login: DieracDelta
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Sorry for the delay! There was a bunch of iterating on my automation to get the eval to properly work. But, I think it's finally working. There *should* be some post going up some by srcbot, (assuming I don't get another deadlock on the store again...). srcbot should really just confirm your pname-based script. It's iterating through all packages (using nix-eval-jobs) and seeing if any changed intermediate attributes (e.g. .src etc), then rebuilding those.

I want to flag a couple I already see with changed src attributes that don't build:

```
jedit.src
filezilla.src
fnlfmt.src
evtest.src
certificate-ripper.src
a2jmidid.src
kicad-*.src
legends-of-equestria.src
openllm.src
part-db.src
```

It looks like we both found fnlfmt which is good news! Reproducible!

Most or all of the rest are benign. For example the kicad is probably resolved by https://github.com/NixOS/nixpkgs/pull/472228 and won't build because `occt-V7_6_2.tar.gz`'s src actually is a 404 right now. I think legends-of-equestria is also a 404 prior to this PR. And, so is certificate-ripper, filezilla, and jedit, and evtest. I've gone ahead and opened issues for these.

a2jmidid is a 403 prior to this PR so it probably doesn't matter. I didn't look into openllm or part-db.

~~I will (soonish) link to a directory containing the build logs in case those are helpful.~~

Link to logs: https://instance-20251227-2125.tail5ca7.ts.net/
