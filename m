From: "teutat3s" <teutat3s@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] [Backport release-26.05] element-{desktop,web-unwrapped}: 1.12.30 -> 1.12.33, use electron 44, element-call: 0.20.3 -> 0.28.0
Date: Thu, 29 Oct 2026 22:02:22 +0000
Message-ID: <580679.c6509345252@nixpkgs.nixlore.dev>
In-Reply-To: <580679@nixpkgs.nixlore.dev>
References: <580679@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/580679#issuecomment-6509345252
X-GitHub-Login: teutat3s
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

nix log /nix/store/wpwqlifw4n8384g8bp8l0pixrf5dhf6g-matrix-js-sdk-43.0.0-unstable-2026-10-01.drv
```
...
Progress: resolved 1, reused 0, downloaded 0, added 0
 ERR_PNPM_NO_OFFLINE_TARBALL  A package is missing from the store but cannot download it in offline mode. The missing package may be downloaded from https://registry.npmjs.org/@bab>
Progress: resolved 1, reused 0, downloaded 0, added 0

ERROR: pnpm failed to install dependencies

If you see ERR_PNPM_NO_OFFLINE_TARBALL above this, follow these to fix the issue:
1. Set pnpmDeps.hash to "" (empty string)
2. Build the derivation and wait for it to fail with a hash mismatch
3. Copy the 'got: sha256-' value back into the pnpmDeps.hash field

If you see ERR_PNPM_LOCKFILE_CONFIG_MISMATCH above this, try changing the pnpm version
Found 'pnpm' with version '10.34.5'
```
