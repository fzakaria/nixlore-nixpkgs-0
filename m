From: "nadja-y" <nadja-y@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] buildLakePackage, leanPackages: init
Date: Sat, 14 Mar 2026 13:44:10 +0000
Message-ID: <497946.c4060576016@nixpkgs.nixlore.dev>
In-Reply-To: <497946@nixpkgs.nixlore.dev>
References: <497946@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/497946#issuecomment-4060576016
X-GitHub-Login: nadja-y
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Correction to [my prior comment](https://github.com/NixOS/nixpkgs/pull/497946#issuecomment-4059570003): "binary-cached" should read "nix-packaged." Proofwidgets is one case where this is strictly necessary (nodejs/npm for TypeScript widgets), but the general motivation is Hydra cache distribution.

On build cost: in my experience, mathlib is surprisingly lightweight — Lake compiles modules as independent processes with mmap'd imports, so memory stays flat. Firefox's PGO pipeline (double build, `big-parallel` Hydra requirement) is substantially heavier.

On scope: academic publishing artifacts are better served by reproducible verification than library packaging. We package the infrastructure layer; automated packaging tooling (à la `cabal2nix`) could expand the curated set as demand warrants. The builder is designed so that communities can maintain independent, nix-native package sets with their own binary caches, decoupled from Reservoir — with a path to upstream into nixpkgs as packages prove generally useful.

On editor setup: I don't use VSCode / VSCodium, so I can't test the InfoView workflow personally. `vscode-extensions.leanprover.lean4` is already in nixpkgs, the Lean LSP is the `lean` binary itself, and `nix develop` provides PATH and LEAN_PATH via setup hooks — consistent with how other builders handle dev shells. Wiring LEAN_PATH into local project configuration for editor integration is application code downstream of the builder and should be LSP-client-agnostic. Happy to help set up a community repo for this if there's interest — the builder as-is enables it.
