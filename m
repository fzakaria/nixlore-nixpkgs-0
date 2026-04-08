From: "phaer" <phaer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/31] nixos: allow core modules to be evaluated more independently.
Date: Wed, 08 Apr 2026 07:03:10 +0000
Message-ID: <507676.c4204420427@nixpkgs.nixlore.dev>
In-Reply-To: <507676@nixpkgs.nixlore.dev>
References: <507676@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/507676#issuecomment-4204420427
X-GitHub-Login: phaer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@rnhmjoj If you haven't seen it, the linked PR with the profile https://github.com/NixOS/nixpkgs/pull/507740 might clear things up: I'll notice breakage by building and testing that.

> I would work on defining exactly which modules are "core" modules and creating a warning or some CI check before making these large treewide changes.

This is, to the contrary, deliberately deductive: I try to get the smallest feasible module set and thereby gather evidence for which modules might be "core" or not.
I believe that's a more meaningful approach compared to theorizing what a good, exact, definition could be, because its value is its practical use.

The VM test for the minimal bootable profile would be the CI check for now. Additional tests, like one for a minimal container profile, would expand coverage a bit later on.
