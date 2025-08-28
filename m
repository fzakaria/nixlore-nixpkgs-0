From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Merge haskell-updates into staging-next or master
Date: Thu, 28 Aug 2025 07:34:41 +0000
Message-ID: <427145.c3232296828@nixpkgs.nixlore.dev>
In-Reply-To: <427145@nixpkgs.nixlore.dev>
References: <427145@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/427145#issuecomment-3232296828
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

So the idea from the perspective of haskell-updates was essentially: Do stabilization on the smaller set and once we're ready to merge *just* rebuild the bigger set and accept whatever breaks (and then fix it on master). So once we merge into staging-next, you would not need to wait on *us*, but just on our rebuilds.

To make this work, we might need to:
- Either do the stabilization on haskell-updates across all 4 platforms like it used to be, or
- At least add some basic builds for compilers and a small set of core packages on all 4 platforms to the smaller set and only do the full package set on x86_64-linux.
- Potentially we'd also need to add some release blockers that depend on haskell, but are not part of the haskell package set, to our small set to make sure we're not causing other, blocking, regressions after merging into staging-next.

> AFAIK the haskell-updates workflow doesn't guarantee that they merge as soon as rebuilds are finished and same for `staging-next` though we're trying rather hard to fix within a couple days in there.

I have literally zero experience with hydra - is there any kind of notification once the rebuilds finish?
