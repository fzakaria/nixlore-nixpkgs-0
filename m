From: "knightfemale" <knightfemale@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/comfyui: add declarative model management
Date: Sun, 27 Sep 2026 03:43:36 +0000
Message-ID: <559742.c5852377392@nixpkgs.nixlore.dev>
In-Reply-To: <559742@nixpkgs.nixlore.dev>
References: <559742@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/559742#issuecomment-5852377392
X-GitHub-Login: knightfemale
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@SuperSandro2000 — could I get a review on this when you have a moment? It's been open a few weeks; all CI is green (`mergeStateStatus: CLEAN`, `no PR failures: SUCCESS`).

This adds `services.comfyui.models`: models declared in the config are fetched with `pkgs.fetchurl` at build time and symlinked into `<dataDir>/models/<installPath>/<name>` by `preStart`, so weights are managed declaratively without joining the package set.

A few design points that might be worth a look:

- `preStart` removes only symlinks resolving into the store, then recreates the managed ones — so a removed declaration leaves no dangling link, while regular files under `<dataDir>/models/` stay untouched.
- `installPaths` accepts a bare string or a list, and concatenates across multiple definitions.
- `${x.drv}` is interpolated rather than the store path string, keeping the models valid GC roots.

Glad to adjust the docs or wording if anything reads off.
