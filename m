From: "mdaniels5757" <mdaniels5757@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/1]_ci:_npins_=E2=86=92_flake?=
Date: Mon, 12 Oct 2026 02:01:33 +0000
Message-ID: <531232.c6116422274@nixpkgs.nixlore.dev>
In-Reply-To: <531232@nixpkgs.nixlore.dev>
References: <531232@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/531232#issuecomment-6116422274
X-GitHub-Login: mdaniels5757
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm not opposed (especially if Dependabot will be making the PRs), but pretty sure ci/update-pinned.sh will (1) need changes (the `nix-shell` shebang and the `nix flake update` command are broken, the latter because the syntax should be `--flake path:.` instead of `.`), and (2) require copying at least `ci/`, and possibly all of nixpkgs, to the store, depending on how it's implemented.

(Why "depending on how it's implemented"? The other possibility for the `nix flake update` command would be `--flake path:../?dir=ci`, which (I believe, based on the docs) would cause the commit message to show "ci/flake.lock: ..." instead of just "flake.lock". This does seem to require copying the whole of nixpkgs to the store, though...)
