From: "cameronraysmith" <cameronraysmith@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] duckdb: 1.3.2 -> 1.4.1; python3Packages.duckdb: 1.3.2 -> 1.4.1; python3Packages.{sqlglot,narwhals,frictionless}: fixes
Date: Mon, 22 Sep 2025 16:01:59 +0000
Message-ID: <444225.c3319914433@nixpkgs.nixlore.dev>
In-Reply-To: <444225@nixpkgs.nixlore.dev>
References: <444225@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/444225#issuecomment-3319914433
X-GitHub-Login: cameronraysmith
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yes I think you got it rebased. The PR's target branch is, correctly, master so it should be rebased, as needed, on master.

Since 
https://github.com/NixOS/nixpkgs/blob/55f2008c61bb08349991e052ee64bd49c5483fd1/pkgs/development/python-modules/duckdb/default.nix#L18-L25
inherits its version from
https://github.com/NixOS/nixpkgs/blob/55f2008c61bb08349991e052ee64bd49c5483fd1/pkgs/by-name/du/duckdb/package.nix#L15-L21
the duckdb python derivation is within the blast radius of this PR and we need to decide how to address https://github.com/NixOS/nixpkgs/pull/444225#issuecomment-3316083087 and any other issues that may have arisen in the update to `1.4.0`.
You can see the CI logs that result from executing nixpkgs-review, after fixing the problem with the scipp package hash, and reveal this issue [here](https://github.com/cameronraysmith/nixpkgs-review-gha/actions/runs/17894997120/job/50880439985#step:6:10295). Again, this was executed on https://github.com/NixOS/nixpkgs/pull/444982, a source branch that has a rebased copy of https://github.com/NixOS/nixpkgs/commit/e78be6fd515e39485ec4bfbffea8d0d94b63270b on nixpkgs/master after fixing the scipp hash in #444684.
