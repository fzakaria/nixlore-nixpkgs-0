From: "repparw" <repparw@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] t3code: 0.0.45 -> 0.1.0
Date: Sat, 17 Oct 2026 23:12:01 +0000
Message-ID: <575132.r5560561391@nixpkgs.nixlore.dev>
In-Reply-To: <575132@nixpkgs.nixlore.dev>
References: <575132@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/575132#pullrequestreview-5560561391
X-GitHub-Login: repparw
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

Built and tested on both Linux platforms:

- **x86_64-linux** — `nix build .#t3code` directly from PR head `30548c3`: `/nix/store/9lw2pj010ap1yh21prc023597dqalda0-t3code-0.1.0` (electron 44.7.2 substituted from cache.nixos.org), `t3 --version` → `t3 v0.1.0`
- **aarch64-linux** — this PR's diff applied to current `nixos-unstable` `55bfb4d74` (electron-unwrapped 44.7.2 is not yet substitutable on the PR base rev for aarch64; the diff does not touch electron): `/nix/store/fay8369dp3j34xw96lqbwfnrh4qc4p49-t3code-0.1.0`, only the three `t3code-*` derivations built locally, `t3 --version` → `t3 v0.1.0`

The change is a clean version / src hash / pnpmDeps hash bump; both fixed-output derivations fetched successfully (hash verification is inherent to FODs), and CI eval is green on all four platforms. LGTM.

Reviewed-by: repparw <repparw@users.noreply.github.com>
