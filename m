From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] haskellPackages.hs-opentelemetry-{exporter-handle,exporter-in-memory,instrumentation-{conduit,hspec,persistent,postgresql-simple,tasty,wai},utils-exceptions}: unbreak
Date: Wed, 22 Apr 2026 20:02:04 +0000
Message-ID: <512285.c4299527042@nixpkgs.nixlore.dev>
In-Reply-To: <512285@nixpkgs.nixlore.dev>
References: <512285@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/512285#issuecomment-4299527042
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> The additions to broken.yaml seem to be partially unrelated (i.e. no (indirect) dependency on the changed packages). Couldn't really make sense of it.

The additions to broken.yaml were done based on the removals in transitive-broken.yaml. I built all of the packages which were removed from that file, kept those which were building fine as is, and added those which were failing to broken.yaml itself.

Now, I'm not sure anymore whether I regenerated hackage packages *before* my changes here, so some of the removals from the transitive-broken file could theoretically come from elsewhere - in any case, this is essentially a manual "mark broken" run, so it shouldn't harm?
