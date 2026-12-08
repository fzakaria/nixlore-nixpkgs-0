From: "lair001" <lair001@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] theme-forge-stellar-burst, theme-forge-stellar-loom, theme-forge-solar-sail, theme-forge-nebular-fusion: init
Date: Tue, 08 Dec 2026 21:23:24 +0000
Message-ID: <564975.c7531688259@nixpkgs.nixlore.dev>
In-Reply-To: <564975@nixpkgs.nixlore.dev>
References: <564975@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/564975#issuecomment-7531688259
X-GitHub-Login: lair001
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

One small follow-up: `theme-forge-stellar-burst` now also sets `dontPatchELF = true`. On Linux, patchelf rewrote the source-built native addon, so it no longer matched the SHA-256 recorded in its own `manifest.json`. Burst doesn't check that hash at runtime, but other consumers of the package do.

Re-verified at b3b616fcbf3f3900ac2f9c81766e7a6d278713cf on native `ubuntu-24.04` and `ubuntu-24.04-arm` runners with `sandbox = true`: [run 48164333833](https://github.com/Knowledge-Forge-AI/theme-forge-packages/actions/runs/48164333833). All three packages and their smoke tests pass.
