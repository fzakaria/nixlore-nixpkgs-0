From: "thomasjm" <thomasjm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] coqPackages: add coqWithPackages/coqWithPackages' functions
Date: Wed, 14 Jan 2026 23:25:49 +0000
Message-ID: <444257.c3752166522@nixpkgs.nixlore.dev>
In-Reply-To: <444257@nixpkgs.nixlore.dev>
References: <444257@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/444257#issuecomment-3752166522
X-GitHub-Login: thomasjm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

FWIW: there is some effort here to support Rocq stuff, e.g. https://github.com/NixOS/nixpkgs/pull/444257/changes#diff-f871e8da6b098cacf1b1a880764f3a09240936060c950f4a794eec3796f533ebR30.

When I first looked at this, I was confused at the state of the Coq/Rocq transition. For example, `pkgs/top-level/coq-packages.nix` actually imports various `rocqPackages`, and defines things like `coqPackages_9_0` in terms of `rocqPackages_9_0`. Since the default `coq` is actually `coq_9_0`, doing `coq.withPackages` currently does employ `rocqPackages`, right?

A couple other notes:
* There is currently nothing in the Nixpkgs manual about Rocq, only Coq.
* There is no top-level `rocq` attribute; only `rocq-core`. So presumably we'd have to add one if we wanted to add `rocq.withPackages`?

I don't know what the plan is, but it appears that `coq`/`coqPackages` currently continue to represent the Coq ecosystem up through version 9.1. And perhaps all we need migration-wise is an alias that defines `rocq` = `coq`?
