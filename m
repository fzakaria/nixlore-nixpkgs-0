From: "marienz" <marienz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] emacs: backport loaddefs-gen fixes
Date: Sat, 07 Nov 2026 13:03:10 +0000
Message-ID: <583977.rc4501831811@nixpkgs.nixlore.dev>
In-Reply-To: <583977.rc4501095763@nixpkgs.nixlore.dev>
References: <583977@nixpkgs.nixlore.dev> <583977.rc4501095763@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/583977#discussion_r4501831811
X-GitHub-Login: marienz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/emacs/sources.nix b/pkgs/applications/editors/emacs/sources.nix

> Maybe an interesting use case?

tl;dr: curiosity.

Someone asked what NixOS's bootstrapping story was (compared to other distros) from the perspective of supply chain security: I figured I'd confirm distrusting cache.nixos.org is actually possible in practice rather than just saying it should work in principle (and confirmed that stdenv recently started bootstrapping from https://github.com/oriansj/stage0-posix instead of a larger binary "seed").

Lessons learned:

- Fetching sources is hard: two had outright disappeared (I fixed one with https://github.com/NixOS/nixpkgs/pull/581377, https://github.com/NixOS/nixpkgs/pull/515225 will fix the other), several were behind Anubis or similar systems that blocked noninteractive fetchers, which I worked around by downloading with a browser and adding the result with nix-prefetch-url)
- nixpkgs fetches a _lot_ of sources: I'm aware of one where those sources include binaries (rust, each rustc release can generally only be built by its previous release, Nix rustc currently uses upstream's previous binary release to build current rustc from source), and assume there's more... avoiding cache.nixos.org and hydra.nixos.org as single points of failure is possible, but not the only thing to worry about.
