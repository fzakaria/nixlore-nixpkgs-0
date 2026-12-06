From: "sternenseemann" <sternenseemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] haskellPackages.nix-serve-ng: add libcpuid to pkg-configDepends
Date: Sun, 06 Dec 2026 11:00:46 +0000
Message-ID: <597872.r6210209474@nixpkgs.nixlore.dev>
In-Reply-To: <597872@nixpkgs.nixlore.dev>
References: <597872@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/597872#pullrequestreview-6210209474
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

This problem arises because `libcpuid` is not required by Lix on non x86_64 platforms, but listed in `Requires.private`. It does not make sense to add it, since it's not actually a dependency.

Instead, the fix would be to apply https://git.lix.systems/lix-project/lix/commit/1396012a030fee90bfeeec508f9cd771ca1f655c to the relevant Lix versions which would correct the entry in `lix.pc` and remove the problem we have been observing.
