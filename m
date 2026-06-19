From: "jopejoe1" <jopejoe1@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Setting `meta.problems` cause eval CI to fail!
Date: Fri, 19 Jun 2026 12:38:42 +0000
Message-ID: <523712.c4751624851@nixpkgs.nixlore.dev>
In-Reply-To: <523712@nixpkgs.nixlore.dev>
References: <523712@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/523712#issuecomment-4751624851
X-GitHub-Login: jopejoe1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > setting `problems.matchers = lib.mkForce [ ];` [...] should be all that's needed for this to work.
> 
> If so, presumably both CI _and_ hydra would need to do this?

Nope only ci we don't want hydra to start trying to build brocken packages.

> We also need to consider whether any `meta.problems` (e.g. `broken`) _should_ block CI & hydra, or at least prevent eval by CI and/or hydra.

These should not block ci at least what we currently have in there, the error ones should make hydra not build the package and the warning one should be ignored by hydra (only there as user warning)
