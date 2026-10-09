From: "me-and" <me-and@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: `nix-functional-tests` fails to build if Git has `withBreakingChanges = true`
Date: Fri, 09 Oct 2026 15:57:13 +0000
Message-ID: <571765.c6084450765@nixpkgs.nixlore.dev>
In-Reply-To: <571765@nixpkgs.nixlore.dev>
References: <571765@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/571765#issuecomment-6084450765
X-GitHub-Login: me-and
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Unless I'm misunderstanding how Nix's packaging works, the failures are still present in the latest Nix code.  I've [updated `nixVersions.git` in my Nixpkgs fork](https://github.com/me-and/nixpkgs/tree/nix-git-version-bump) to the tip of the master branch, but I still see a new failure for this test when building with breaking changes.

Indeed there are now _more_ failing tests!

Summary of failures from the build log
```
Summary of Failures:

 42/229 main - nix-functional-tests:fetchGitRefs                            FAIL            0.95s   exit status 1
 44/229 main - nix-functional-tests:fetchGit                                FAIL            1.83s   exit status 1
 48/229 main - nix-functional-tests:fetchGitShallow                         FAIL            2.40s   exit status 1
 50/229 main - nix-functional-tests:fetchGitSubmodules                      FAIL            3.49s   exit status 1
176/229 flakes - nix-functional-tests:flakes                                FAIL            0.95s   exit status 1
177/229 flakes - nix-functional-tests:edit                                  FAIL            0.40s   exit status 1
179/229 flakes - nix-functional-tests:circular                              FAIL            0.35s   exit status 1
181/229 flakes - nix-functional-tests:init                                  FAIL            0.46s   exit status 1
183/229 flakes - nix-functional-tests:inputs                                FAIL            0.61s   exit status 1
184/229 flakes - nix-functional-tests:follow-paths                          FAIL            0.34s   exit status 1
185/229 flakes - nix-functional-tests:unlocked-override                     FAIL            0.36s   exit status 1
188/229 flakes - nix-functional-tests:absolute-paths                        FAIL            0.41s   exit status 1
191/229 flakes - nix-functional-tests:flake-in-submodule                    FAIL            0.78s   exit status 1
192/229 flakes - nix-functional-tests:eval-cache                            FAIL            0.46s   exit status 1
195/229 flakes - nix-functional-tests:dubious-query                         FAIL            0.44s   exit status 1
197/229 flakes - nix-functional-tests:shebang                               FAIL            0.50s   exit status 1
200/229 flakes - nix-functional-tests:commit-lock-file-summary              FAIL            0.42s   exit status 1
201/229 flakes - nix-functional-tests:relative-paths                        FAIL            0.50s   exit status 1
202/229 flakes - nix-functional-tests:symlink-paths                         FAIL            0.32s   exit status 1
203/229 flakes - nix-functional-tests:non-flake-inputs                      FAIL            0.65s   exit status 1
205/229 flakes - nix-functional-tests:source-paths                          FAIL            0.30s   exit status 1
207/229 flakes - nix-functional-tests:old-lockfiles                         FAIL            0.36s   exit status 1
208/229 flakes - nix-functional-tests:trace-ifd                             FAIL            0.33s   exit status 1
209/229 flakes - nix-functional-tests:get-flake                             FAIL            0.42s   exit status 1
211/229 git - nix-functional-tests:exact-rev-fetch-bucketed-refs            FAIL            0.39s   exit status 1
212/229 git - nix-functional-tests:symlinked-repo                           FAIL            0.26s   exit status 1
213/229 git - nix-functional-tests:packed-refs-no-cache                     FAIL            0.40s   exit status 128
229/229 repl - nix-functional-tests:reload-flakes                           FAIL           125.74s   exit status 1

Ok:                193
Fail:              28
Skipped:           8
```
npb build log and output to confirm this is a new failure
## [`npb`](https://github.com/samestep/npb/tree/v1.1.3) · dfe151b038d4431663d11340844cc0579d7fbd5f → dfe151b038d4431663d11340844cc0579d7fbd5f\*

Expand this for a reproducible command.
```sh
npb --base dfe151b038d4431663d11340844cc0579d7fbd5f --head dfe151b038d4431663d11340844cc0579d7fbd5f --patch /dev/stdin -p nixVersions.nixComponents_git.nix-functional-tests -s x86_64-linux <<'PATCH'
diff --git a/pkgs/by-name/gi/git/package.nix b/pkgs/by-name/gi/git/package.nix
index 0356eed7243a..b2896a0a58ae 100644
--- a/pkgs/by-name/gi/git/package.nix
+++ b/pkgs/by-name/gi/git/package.nix
@@ -56,7 +56,7 @@
   cargo,
   rustc,
   nix-update-script,
-  withBreakingChanges ? false,
+  withBreakingChanges ? true,
 }:

 assert osxkeychainSupport -> stdenv.hostPlatform.isDarwin;
PATCH
```
Expand this for a legend of all symbols below.
- ✅ = successfully built
- ❌ = failed to build
- 🚫 = dependency failed to build
- ❔ = couldn't try to build
- ⏩ = failed to evaluate
- ➖ = doesn't exist

### `x86_64-linux`

✅ → ❌ · 1 package
- `nixVersions.nixComponents_git.nix-functional-tests`
