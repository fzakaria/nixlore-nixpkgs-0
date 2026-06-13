From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] haskellPackages.{rvar,QuickCheck-safe}: fix build
Date: Sat, 13 Jun 2026 16:16:30 +0000
Message-ID: <531374.c4699074040@nixpkgs.nixlore.dev>
In-Reply-To: <531374@nixpkgs.nixlore.dev>
References: <531374@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/531374#issuecomment-4699074040
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Now, it would normally be enough for me to have the two fixed packages build - the other reverse dependencies could be looked at later.

But this stuck out to me:

```
random-fu> Warning:
random-fu>     This package indirectly depends on multiple versions of the same package. This is very likely to cause a compile failure.
random-fu>       package rvar (rvar-0.3.0.2-D0mCYjFjxKUH72DGZ2VYwd) requires random-1.2.1.3-Kaol5ci29I9CxTelfb2V3i
random-fu>       package random-fu (random-fu-0.3.0.1) requires random-1.2.1.3-Kaol5ci29I9CxTelfb2V3i
random-fu>       package random-shuffle (random-shuffle-0.0.4-8ChS5TRrIif6DSqUrdNOb1) requires random-1.3.1-7URfp0XbnnCKvDKT0MHlwJ
random-fu>       package MonadRandom (MonadRandom-0.6.2.1-4ZazgL8OAS4TOigv9PObe) requires random-1.3.1-7URfp0XbnnCKvDKT0MHlwJ
```

We should probably look at whether the current fix for rvar / random here is the right approach.
