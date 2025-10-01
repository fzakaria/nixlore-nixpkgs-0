From: "bb010g" <bb010g@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] pkgs/development/compilers/llvm: use makeScopeWithSplicing
Date: Wed, 01 Oct 2025 23:03:22 +0000
Message-ID: <445668.c3358450959@nixpkgs.nixlore.dev>
In-Reply-To: <445668@nixpkgs.nixlore.dev>
References: <445668@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/445668#issuecomment-3358450959
X-GitHub-Login: bb010g
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> `lib.makeOverridable` specifically decorates the `overrrideAttrs` attribute (and the `overrideDerivation`attribute) to preserve its own effect. IIRC, @infinisil abstracted such functionality as the internal function `overrideResult` in the `makeOverride` implementatio in PR #67809.

I've messed around with a patch for exposing `overrideResult` from `lib.customisation.makeOverridable` and it had a negligible effect on eval times and memory usage in a successful full eval (`nix-build ci -A eval.baseline --arg quickTest false`). Additionally, it'd allow cleaning up some Nixpkgs machinery that currently emulates `overrideResult`. (I haven't tested NixOS with that patch at all.) I should probably get around to submitting that. I think the `lib.customisation.makeScope`s using `.overrideResult`, when available, to equip their attributes would resolve #447012.
