From: "uninsane" <uninsane@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] signal-desktop: fix cross compilation
Date: Sat, 20 Dec 2025 20:15:43 +0000
Message-ID: <472619.c3678083921@nixpkgs.nixlore.dev>
In-Reply-To: <472619@nixpkgs.nixlore.dev>
References: <472619@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/472619#issuecomment-3678083921
X-GitHub-Login: uninsane
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Why do we need to also specify `buildPackages` for `nodejs_22`? I would expect that `buildPackages.pnpm_10.override { nodejs = nodejs_22; }` will be working since `pnpm` is built for the build machine and `nodejs_22` is correctly spliced, however, I've checked that and we still end up with wrongly patched shebangs.

if we track the package sets everything comes from (in pseudocode):
- `pkgs.signal-desktop = pkgs.callPackage ./by-name/si/signal-desktop { }`.
  - `pkgs.callPackage` gives us `nodejs = pkgs.nodejs`.
- `pkgs.buildPackages.pnpm_10 = pkgs.buildPackages.callPackage ./by-name/pn/pnpm_10 { }`. 
  - `pkgs.buildPackages.callPackage` takes from its own set, so  `pkgs.buildPackages.pnpm_10` gets `nodejs = pkgs.buildPackages.nodejs`.

so the simple answer is that `buildPackages.pnpm_10.override { nodejs = buildPackages.nodejs; }` is a no-op: if we're overriding for the sake of pinning a version, we should source from the same package sets as the previous arguments were sourced, e.g. `buildPackages.pnpm_10.override { nodejs = buildPackages.nodejs_22; }`.
