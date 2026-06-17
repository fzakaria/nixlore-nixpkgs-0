From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] stdenv/check-meta: route warnings through handleEvalIssue
Date: Wed, 17 Jun 2026 11:06:45 +0000
Message-ID: <523892.r4514925923@nixpkgs.nixlore.dev>
In-Reply-To: <523892@nixpkgs.nixlore.dev>
References: <523892@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/523892#pullrequestreview-4514925923
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

While the code here looks fine, this would break channel updates, because those require no warnings to be generated. See https://github.com/NixOS/nixpkgs/issues/371223 for more context.

Specifically `nix-build pkgs/top-level/release.nix -A release-checks` (defined [here](https://github.com/NixOS/nixpkgs/blob/master/pkgs/top-level/nixpkgs-basic-release-checks.nix)) fails if there's any package that has a problem.

I'll think about other potential approaches, but blocking this for now.

Edit: See https://github.com/NixOS/nixpkgs/issues/523712#issuecomment-4730792308
