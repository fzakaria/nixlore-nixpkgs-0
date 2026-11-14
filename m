From: "DerGuteMoritz" <DerGuteMoritz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] chicken: Run egg tests in installCheckPhase
Date: Sat, 14 Nov 2026 10:18:14 +0000
Message-ID: <573155.c6875794035@nixpkgs.nixlore.dev>
In-Reply-To: <573155@nixpkgs.nixlore.dev>
References: <573155@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/573155#issuecomment-6875794035
X-GitHub-Login: DerGuteMoritz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

OK ended up squashing the commits after all so that the conflict resolution was less hairy. Egg cross compilation currently still fails for me, e.g.:

```
$ nix-build -A pkgsCross.aarch64-multiplatform.chickenPackages_6.chickenEggs.srfi-1
this derivation will be built:
  /nix/store/d7an99h3c0z41j3ng42h76a2xn4c1ix7-chicken-6-srfi-1-aarch64-unknown-linux-gnu-0.5.1.drv
building '/nix/store/d7an99h3c0z41j3ng42h76a2xn4c1ix7-chicken-6-srfi-1-aarch64-unknown-linux-gnu-0.5.1.drv'...
Running phase: updateAutotoolsGnuConfigScriptsPhase
Running phase: updateAutotoolsGnuConfigScriptsPhase
Running phase: chickenCrossToolsPhase
Running phase: installPhase
error: Cannot build '/nix/store/d7an99h3c0z41j3ng42h76a2xn4c1ix7-chicken-6-srfi-1-aarch64-unknown-linux-gnu-0.5.1.drv'.
       Reason: builder failed with exit code 3.
       Output paths:
         /nix/store/63slpgh93lgcfvbimh8l7zvfsrr46l3a-chicken-6-srfi-1-aarch64-unknown-linux-gnu-0.5.1
         /nix/store/jdn7p4m33qq7kijavyibpwxkzzaqpgp7-chicken-6-srfi-1-aarch64-unknown-linux-gnu-0.5.1-dev
       Last 4 log lines:
       > Running phase: updateAutotoolsGnuConfigScriptsPhase
       > Running phase: updateAutotoolsGnuConfigScriptsPhase
       > Running phase: chickenCrossToolsPhase
       > Running phase: installPhase
       For full logs, run:
         nix log /nix/store/d7an99h3c0z41j3ng42h76a2xn4c1ix7-chicken-6-srfi-1-aarch64-unknown-linux-gnu-0.5.1.drv
```

The exit code 3 is from `chicken-install`. Have to stop now, will investigate further tomorrow. Hints welcome!
