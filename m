From: "eveeifyeve" <eveeifyeve@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] rift-wm: 0.6.7 -> 0.8.5
Date: Sun, 15 Nov 2026 00:23:35 +0000
Message-ID: <576297.c6886535140@nixpkgs.nixlore.dev>
In-Reply-To: <576297@nixpkgs.nixlore.dev>
References: <576297@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/576297#issuecomment-6886535140
X-GitHub-Login: eveeifyeve
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> tested this on aarch64-darwin with both `nix-build -A rift-wm --no-out-link` and `nixpkgs-review pr 576297`.
> 
> the package compiles, but checkPhase appears to hang. cargo test starts 909 tests, and several reactor tests don't seem to finish. nixpkgs-review was still in checkPhase after 20 minutes.
> 

See Below.

> i ran into the same issue while working on [#587994](https://github.com/NixOS/nixpkgs/pull/587994). switching to cargo-nextest and excluding the problematic reactor tests got the build working. i also had to exclude one menu bar layout test because CoreText returns different font metrics in the nix build environment. the remaining tests passed.

As discussed in matrix this might just be a macos bug, but the issue was reported upstream https://github.com/acsandmann/rift/issues/679, so this shouldn't derail this pr.
