From: "ecofighter" <ecofighter@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: pkgsStatic.opaline
Date: Wed, 24 Dec 2025 16:43:26 +0000
Message-ID: <473684.c3690226518@nixpkgs.nixlore.dev>
In-Reply-To: <473684@nixpkgs.nixlore.dev>
References: <473684@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/473684#issuecomment-3690226518
X-GitHub-Login: ecofighter
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I investigated and found a few things:

1. Cause
`pkgsStatic` is defined as a crossSystem, and the cross-compilation `stdenv` was not being inherited by packages under `ocamlPackages`.
2. Solution
Explicitly inheriting `ocamlPackages` in callPackage resolves this. This required adding opaline to `pkgs/top-level/all-packages.nix` instead of relying on auto-generation in `by-name-overlay.nix`.
3. New issue
dune has the same cross-compilation issue. Other packages depending on ocamlPackages likely have similar problems.
