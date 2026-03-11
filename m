From: "euank" <euank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] anki: don't vendor Python dependencies
Date: Wed, 11 Mar 2026 08:43:01 +0000
Message-ID: <498089.c4037482645@nixpkgs.nixlore.dev>
In-Reply-To: <498089@nixpkgs.nixlore.dev>
References: <498089@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/498089#issuecomment-4037482645
X-GitHub-Login: euank
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I definitely don't think we should merge this and intentionally break users unless we have a stronger reason than "this isn't idiomatic", i.e. unless this is specifically blocking some other PR or effort.
Is this issue blocking other important changes or efforts? Is there more context for the urgency?

It does appear that naively swapping in the nixpkgs versions of all the python dependencies does end up with a working anki binary, though I'm not sure if there's any more subtle breakages in functionality

https://github.com/euank/nixpkgs/commit/98aa3353ef43fc3f096680efbf19dabc7d31f225

I s'pose the pragmatic thing is to go with that (though I'm sure there's a more pragmatic way to relax the dependency versions, I guess `pythonRelaxDepsHook` probably works here).

Ignorable rambling
... It's neither here nor there, but it does seem a bit inconsistent that we've ended up with such different norms for different package ecosystems within nixpkgs, like the yarn and rust portions of the anki packaging both use the versions specified by the upstream lockfiles because that's idiomatic in nixpkgs for both of them (`rustPlatform.fetchCargoVendor` and `yarn-berry.fetchYarnBerryDeps` are both idiomatic enough, and both stick to the application's versions of dependencies), while for python and C we're doing the normal linux-distro thing of encouraging single system-wide versions of each dependency.

For C, we're kinda forced for some dependencies, like libmesa and such need to match so graphics work, and similar for GTK and QT libraries.

For python, other linux-distros are forced to minimize package versions because there's a global site-packages, but nix doesn't have that constraint, we can do whatever we want.

I get that it's nice to have a smaller nix store, that it's nice to be able to patch a bug in a library in one place, and have it be fixed for more applications total, so there's definitely strong points for minimizing package versions and preferring the nixpkgs versions....

But on the reverse side, upstream has tested one set of python packages, just like they've tested one set of node-packages and rust packages, and they've clearly noted down those versions in a lock-file. We're signing ourselves up for more involved maintenance work for a package by diverging from upstream's versions.

.... I don't really have any strong point here, just that it seems like nixpkgs has picked opposite approaches for different language ecosystems.
