From: "thunze" <thunze@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixosTests.command-not-found: init
Date: Mon, 12 Oct 2026 22:08:00 +0000
Message-ID: <512785.c6133503581@nixpkgs.nixlore.dev>
In-Reply-To: <512785@nixpkgs.nixlore.dev>
References: <512785@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/512785#issuecomment-6133503581
X-GitHub-Login: thunze
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I do think this test is useful given the fact that we saw a regression of this behavior in the past. There are other tests that do similar eval-time assertions. And testing the functionality of command-not-found at runtime via a VM test also seems useful, although it could be argued that additionally testing `dbPath`-dependent behavior and maybe also the behavior of command-not-found in an actual shell would be even better since that's what's actually configured in the module (otherwise the things that are currently tested at runtime could also be a simple package test — if we had a package attr).

But I also see a discoverability problem here. Ideally, the package would live under `pkgs` and have `passthru.tests` set to include the NixOS test. I guess that could be done if the DB path was properly configurable besides patching the source via `replaceVars`, but that unfortunately isn't the case right now.

For now, I think a good solution to that problem would be to add the test to `passthru.tests` of the package definition in the NixOS module, if only purely for discoverability. At least speaking from my own experience, I usually discover that a package definition has `passthru.tests` by noticing their definition in the derivation. And after all, the NixOS module is also where changes would happen that are most likely to influence whether the NixOS test fails or not.
