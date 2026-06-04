From: "collares" <collares@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] leanPackages.lean4: 4.29.0 -> 4.30.0
Date: Thu, 04 Jun 2026 18:38:15 +0000
Message-ID: <511524.c4625076035@nixpkgs.nixlore.dev>
In-Reply-To: <511524@nixpkgs.nixlore.dev>
References: <511524@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/511524#issuecomment-4625076035
X-GitHub-Login: collares
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Individual file compression also feels a bit obscuring/redundant when we always ship the entire output anyway.

One thing to keep in mind is that upstream does this because ltars can be reused: If you have two different mathlib branches, then the "base files" in both branches will likely be the same, and the changes will often be concentrated on files closer to leaves. If this happens, some ltars will be shared between branches. That is, separate ltars allow for input-addressed caches, very similar to what Nix does on the package level.

If we just ship one mathlib version per Lean release, this deduplication is unlikely to matter, so a big archive is advantageous. If Nixpkgs supports a `nix develop`-style workflow for Mathlib (i.e. compiling to the Nix store) in the future, or if a flake wants to start shipping daily versions of Mathlib, then separate ltars would have advantages. I think I'm more in favor of a big archive now.
