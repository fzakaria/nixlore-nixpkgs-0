From: "MattSturgeon" <MattSturgeon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nix_2_3: drop and raise minver to 2.18
Date: Fri, 08 Aug 2025 19:35:18 +0000
Message-ID: <428076.c3169096499@nixpkgs.nixlore.dev>
In-Reply-To: <428076@nixpkgs.nixlore.dev>
References: <428076@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/428076#issuecomment-3169096499
X-GitHub-Login: MattSturgeon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I'm currently implementing that "ratchet style" check for eval consistency between nix and lix versions.

Is the goal to check nix implementations eval our tests correctly, or to check that nixpkgs itself is compatible with the minimum-supported version? (Or both)?

Having a check for eval consistency between nix versions/implementations sounds useful, but my understanding was the reason we kept the minimun-version test around was to ensure nixpkgs doesn't inadvertently start using newer syntax or language features.

So even with this new "ratchet" test, I still think we need to find a way to package and cache the minimum supported version, ideally outside of the `pkgs` tree.

> I get a different hash for `tests.devShellTools.nixos` (and `tests.devShellTools.unstructuredDerivationInputEnv`)

That's concerning...
