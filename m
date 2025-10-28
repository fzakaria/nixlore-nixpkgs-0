From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] Reapply "splice.nix: make pkgs splicedPackages"
Date: Tue, 28 Oct 2025 15:24:46 +0000
Message-ID: <456138.c3457059202@nixpkgs.nixlore.dev>
In-Reply-To: <456138@nixpkgs.nixlore.dev>
References: <456138@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/456138#issuecomment-3457059202
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I now did the following verification:
- ran a `nix repl` session with `NIXPKGS_ALLOW_UNFREE=1`
- took the output of `lib.mapAttrs (_: ps: ps.hello) pkgsCross` (aka the hello package for every cross example we have)
- diffed the output from before this PR to after this PR
- on all 4 major platforms

I found a diff for the windows platforms, which I fixed in the latest push. Afterwards, there was no diff anymore.

I also `[ pkgsStatic.hello pkgsLLVM.hello pkgsMusl.hello pkgs.i686Linux.hello pkgsExtraHardening.hello pkgsArocc.hello pkgsZig.hello ]` on both x86_64-linux and aarch64-darwin. Same hashes (or same eval error as before).

I'll have to see whether any rebuilds remain after this push and look into them in more detail. In general, it'd not be unexpected to have *some* hashes changing - for cases where the packages should have been spliced before but were not.
