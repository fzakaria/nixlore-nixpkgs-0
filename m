From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nix_2_3: drop and raise minver to 2.18
Date: Mon, 04 Aug 2025 17:54:36 +0000
Message-ID: <428076.c3151820884@nixpkgs.nixlore.dev>
In-Reply-To: <428076@nixpkgs.nixlore.dev>
References: <428076@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/428076#issuecomment-3151820884
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> The "if it's marked as insecure, it's not built by Hydra, and by this we cannot use it in CI" argument is a bit too absolute. It's not that all GH actions pipelines need to use c.n.o.
> 
> You could also have a static build, pull it from an older nixpkgs checkout, or pull it from another binary cache.

While that's technically true, it's a bit orthogonal to this PR, at least to the removal of Nix 2.3 part: If we do any of that, we don't need Nix 2.3 in latest Nixpkgs anymore, so don't need to keep it around *for that reason*.

It is relevant for the discussion about raising `minver.nix`, but my understanding now is that nobody actually wants to *use* Nixpkgs with Nix 2.3. If anyone was to implement a "hashing and eval semantics match" check, they could just go around `./default.nix` and import `./pkgs/top-level/impure.nix` directly - at least as long as Nixpkgs doesn't use unsupported syntax.

So, TLDR of the discussion herein for me:
- Keeping Nix 2.3 or minver=2.3 in Nixpkgs will not magically make sure that Nixpkgs still evaluates with that version, we need CI for it.
- CI doesn't benefit from having Nix 2.3 in Nixpkgs, because it can't use it in the current state anyway.
- Interest in Nix 2.3 seems to be only wrt to "hashing and eval semantics" consistency, not about actually running it.

My conclusion: Removal of Nix 2.3 should be fine, we don't actually need it anymore.
