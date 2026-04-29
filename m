From: "N4CH723HR3R" <N4CH723HR3R@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] formats.kdl: init (usage ergonomics)
Date: Wed, 29 Apr 2026 01:47:56 +0000
Message-ID: <426828.c4340295282@nixpkgs.nixlore.dev>
In-Reply-To: <426828@nixpkgs.nixlore.dev>
References: <426828@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/426828#issuecomment-4340295282
X-GitHub-Login: N4CH723HR3R
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Stale pr? I would love to have this, even it its would do IFD, but as idea, would it be better to implement this at the `builtins` level? As a nix function like `toJSON`, it would offer the same benefits as the rust implementation of this as well as be incredibly fast.

no, to be a builtins function you would need to ALWAYS provide the same input/output as long as the tree stays the same. there is a reason why [builtins.toTOML](https://github.com/NixOS/nix/issues/3929) doesnt exist

> By relying on a library, we are subjected to all changes in its output format, (...) for Nix this is not acceptable, because the output of evaluation must be byte for byte reproducible, as it affects derivation hashes.
