From: "SFrijters" <SFrijters@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] buildGoModule.goModules: enable strictDeps, __structuredAttrs
Date: Sat, 05 Sep 2026 22:04:32 +0000
Message-ID: <555294.c5555091444@nixpkgs.nixlore.dev>
In-Reply-To: <555294@nixpkgs.nixlore.dev>
References: <555294@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/555294#issuecomment-5555091444
X-GitHub-Login: SFrijters
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

First thoughts:

* I've become a bit leery of `__structuredAttrs` in a builder that includes arbitrary code snippets by design, i.e. here the `mod*Phase` variables and behaviours inherited from the main derivation (below "The following inheritance behavior is not trivial to expect..."). I don't see anything dangerous in nixpkgs regarding the `mod*Phase` variables (only one is used once), but maybe we also need to check those inherited variables for possible breakage.
* This probably warrants a release note as it might break out of tree things.
* Small scope creep: can we use `stdenvNoCC`?
