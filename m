From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 000/100] ghc: 9.8.4 -> 9.10.3; Stackage LTS: 23.27 -> 24.9
Date: Sun, 14 Sep 2025 13:20:53 +0000
Message-ID: <429810.c3289540521@nixpkgs.nixlore.dev>
In-Reply-To: <429810@nixpkgs.nixlore.dev>
References: <429810@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/429810#issuecomment-3289540521
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

For the past two weeks I was responsible for driving this PR / the haskell-updates branch forward. We did make some major progress in this time, both for the current Stackage major upgrade, but also for our release cycle goals.

We have now dropped a lot of the older compiler versions according to Nixpkgs' GHC Deprecation Policy. There are still a few potential targets, but the biggest chunk is done.

The upgrade to Stackage 24 made good progress. AFAICT, we only have a single dependency, `stack`, failing to build for the `mergeable` job, which defines the minimum requirement to merge this branch. My best guess is, that we should be able to merge within the next two weeks. Thus, **I would like to encourage all maintainers** who had already been pinged earlier in this PR, **to take another look at their packages**. If we can't fix all of them, they will be marked broken before merge!

We also have a few hundred unmaintained packages which might become broken after this. If you're not already maintaining your dependencies, you better sign up now!

Since we are currently in a bigger rebuild after the release of GHC 9.10.3, the status report at https://github.com/cdepillabout/nix-haskell-updates-status is still showing a lot of pending builds. I did take an older report though, removed all the maintained packages that were already building for me locally and updated the comment in https://github.com/NixOS/nixpkgs/pull/429810#issuecomment-3167461149.

@sternenseemann, your turn again!
