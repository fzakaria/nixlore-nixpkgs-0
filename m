From: "IanHollow" <IanHollow@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] steam,steam-unwrapped: add Darwin bootstrap package
Date: Sun, 15 Mar 2026 14:42:23 +0000
Message-ID: <499915.c4063130785@nixpkgs.nixlore.dev>
In-Reply-To: <499915@nixpkgs.nixlore.dev>
References: <499915@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/499915#issuecomment-4063130785
X-GitHub-Login: IanHollow
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@K900 I adjusted this in the direction you suggested. Darwin `pkgs.steam` no longer exports `buildRuntimeEnv`. It is now just the bootstrap app wrapper. To keep Darwin evaluation passing CI, I moved the Linux-only `steam.buildRuntimeEnv` consumers (`heroic` and `umu-launcher`) to follow the existing wrapper pattern used in nixpkgs: they use the wrapped FHS environment on Linux, and fall back to their unwrapped derivation off Linux so their metadata still evaluates without pulling in Linux-specific runtime machinery.

Locally revalidated after the change:
- `nix eval` for `pkgs.steam.passthru` shows no `buildRuntimeEnv` on Darwin
- `nix eval` for `pkgs.heroic.meta.platforms` and `pkgs."umu-launcher".meta.platforms` still succeeds on Darwin
- `env NIXPKGS_ALLOW_UNFREE=1 nix build .#steam --impure -L`
- `env NIXPKGS_ALLOW_UNFREE=1 nix build .#steam-unwrapped --impure -L`
- updater idempotence + codesign/file checks still pass
