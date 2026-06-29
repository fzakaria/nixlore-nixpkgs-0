From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [Backport staging-26.05] curl{,Minimal}: patch shebang of wcurl script with host runtimeShell
Date: Mon, 29 Jun 2026 08:07:16 +0000
Message-ID: <535878.c4830281144@nixpkgs.nixlore.dev>
In-Reply-To: <535878@nixpkgs.nixlore.dev>
References: <535878@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/535878#issuecomment-4830281144
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Seems like `$dev/bin/curl-config` references build bash. I must have missed this on unstable, as I can also see the same there. I'll create a follow-up PR

Sorry about this! I admit I checked only that `$out/bin/wcurl` doesn't reference buildPlatform's `runtimeShell`, and I haven't checked whether the `disallowedReferences` don't break the cross package.

See fix for branch `staging` here:

- https://github.com/NixOS/nixpkgs/pull/536570

I admit I haven't found time to check whether `pkgsCross.aarch64-multiplatform.curlMinimal` still builds with it, but I'm hopeful. If you can check this PR with your already available in cache dependencies of `pkgsCross.aarch64-multiplatform.curlMinimal`, it'd be great :).

As for the backport, maybe we should give a few months for this change to settle - after all no one has complained about this runtimeShellPackage reference, so maybe we should give cross users time to adjust to this on unstable - stable users should not be affected at all by all of these PRs. What do you think?
