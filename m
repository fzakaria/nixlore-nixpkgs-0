From: "me-and" <me-and@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: `nix-functional-tests` fails to build if Git has `withBreakingChanges = true`
Date: Thu, 08 Oct 2026 15:08:20 +0000
Message-ID: <571765@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/571765
X-GitHub-Login: me-and
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Git v3 breaking changes tracking issue: #567918

Git v3 (and Git v2 when compiled with breaking changes enabled) includes – as the name implies – several breaking changes. Building `nix` in this mode currently has a dependency failure: `nix-functional-tests`.

Building on commit 847c87de24b9 on x86_64-linux, with the following command (slightly convoluted as I can't work out a trivial way to access the relevant derivation directly):

    nix-instantiate \
        -A nix.buildInputs \
        --arg overlays '[ (final: prev: { git = prev.git.override { withBreakingChanges = true; }; }) ]' |
      grep nix-functional-tests |
      xargs nix-store --realise

the build fails during the `checkPhase`:

Nix build log extract
```
Summary of Failures:

 15/209 main - nix-functional-tests:fetchGitRefs                            FAIL            1.15s   exit status 1
 20/209 main - nix-functional-tests:fetchGitShallow                         FAIL            1.46s   exit status 1
 21/209 main - nix-functional-tests:fetchGit                                FAIL            1.81s   exit status 1
 40/209 main - nix-functional-tests:fetchGitSubmodules                      FAIL            1.86s   exit status 1
157/209 flakes - nix-functional-tests:edit                                  FAIL            1.47s   exit status 1
160/209 flakes - nix-functional-tests:flakes                                FAIL            3.87s   exit status 1
161/209 flakes - nix-functional-tests:circular                              FAIL            1.70s   exit status 1
162/209 flakes - nix-functional-tests:init                                  FAIL            1.85s   exit status 1
163/209 flakes - nix-functional-tests:inputs                                FAIL            1.84s   exit status 1
164/209 flakes - nix-functional-tests:follow-paths                          FAIL            1.53s   exit status 1
169/209 flakes - nix-functional-tests:unlocked-override                     FAIL            1.57s   exit status 1
170/209 flakes - nix-functional-tests:absolute-paths                        FAIL            1.16s   exit status 1
174/209 flakes - nix-functional-tests:eval-cache                            FAIL            1.22s   exit status 1
176/209 flakes - nix-functional-tests:flake-in-submodule                    FAIL            2.50s   exit status 1
177/209 flakes - nix-functional-tests:dubious-query                         FAIL            1.64s   exit status 1
178/209 flakes - nix-functional-tests:shebang                               FAIL            1.67s   exit status 1
180/209 flakes - nix-functional-tests:commit-lock-file-summary              FAIL            1.66s   exit status 1
182/209 flakes - nix-functional-tests:symlink-paths                         FAIL            0.97s   exit status 1
183/209 flakes - nix-functional-tests:relative-paths                        FAIL            2.00s   exit status 1
186/209 flakes - nix-functional-tests:non-flake-inputs                      FAIL            2.63s   exit status 1
188/209 flakes - nix-functional-tests:source-paths                          FAIL            1.01s   exit status 1
190/209 flakes - nix-functional-tests:trace-ifd                             FAIL            1.37s   exit status 1
191/209 flakes - nix-functional-tests:old-lockfiles                         FAIL            1.50s   exit status 1
194/209 git - nix-functional-tests:packed-refs-no-cache                     FAIL            2.08s   exit status 128

Ok:                177
Fail:              24
Skipped:           8
```
This failure doesn't occur without the `--overlays` argument.

This build failure will need to be resolved one way or another before we can make Git v3 the default in Nixpkgs. First step is probably working out whether this failure is specific to Nixpkgs or something that also affects upstream when using a version of Git compiled with breaking changes.

Tagging nix package maintainers: @Artturin @lovesegfault @Mic92 @philiptaron @roberth @tomberek @xokdvium @balsoft @andir @pyrox0

---
GitHub: https://github.com/NixOS/nixpkgs/issues/571765
