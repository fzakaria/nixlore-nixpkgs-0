From: "aciceri" <aciceri@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] helix: build tree-sitter grammars from source
Date: Wed, 18 Feb 2026 11:09:15 +0000
Message-ID: <452275.c3920191502@nixpkgs.nixlore.dev>
In-Reply-To: <452275@nixpkgs.nixlore.dev>
References: <452275@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/452275#issuecomment-3920191502
X-GitHub-Login: aciceri
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I've also just realized that this PR broke `diffsitter` on `darwin`, not sure why `nixpkgs-review` didn't catch it. Unfortunately it seems that I can't delete store paths on `darwin` machine I'm connecting to (maybe because I'm not `root`, haven't spent too much time on it).

The issue is that `tree-sitter-grammars.tree-sitter-sshclientconfig` has a different hash on `darwin` because of its case insensitive file system (there is a clash between two directories), this doesn't to break `helix` because it uses a pinned older version that didn't have this clash.

We could solve the problem by adding a way to pass `postFetch` to the grammars in the `grammar-sources.nix` but I'm not sure, I may open a draft PR to discuss it. Meanwhile do we want to temporarily mark that specific grammar as broken (and override it as unbroken in `helix`) so `diffsitter` (which depends on all the grammars) will build again?
