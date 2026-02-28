From: "sarahec" <sarahec@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: python!=3.13: new "missing dependencies" error on mulitple packages
Date: Sat, 28 Feb 2026 00:56:54 +0000
Message-ID: <494500.c3975921956@nixpkgs.nixlore.dev>
In-Reply-To: <494500@nixpkgs.nixlore.dev>
References: <494500@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/494500#issuecomment-3975921956
X-GitHub-Login: sarahec
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit


> [@sarahec](https://github.com/sarahec) If [6733ac8](https://github.com/NixOS/nixpkgs/commit/6733ac8b14e753864cdc44b340c9490e29653fcc) is what you meant and you're positive it will not impact nixos/passthru tests

I built and ran the passthru tests before publishing the PR.

re: whether to patch out `setuptools_changelog_shortener`, no other derivation in nixpkgs uses it. The only maintenance risk is if it's ever taken out of the upstream, in which case `replace-fail` will report the failure clearly.

As to why the dependency check works on 3.13 (the current default) but breaks on other versions, I suspect it's probably caused by setuptools.

If you can list other packages with this same issue, it would be a big help.
