From: "me-and" <me-and@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] git: read system config from /etc on Darwin
Date: Tue, 17 Nov 2026 12:05:15 +0000
Message-ID: <571580.r5936296651@nixpkgs.nixlore.dev>
In-Reply-To: <571580@nixpkgs.nixlore.dev>
References: <571580@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/571580#pullrequestreview-5936296651
X-GitHub-Login: me-and
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

A couple of specific comments below.

As I said in my previous review, I note the commit messages don't comply with the [AI transparency policy](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#transparency), which requires both the tool name (e.g. Claude Code) *and* the primary model and version (e.g. Claude Opus 5.5).

I'd also prefer if the commit message was word wrapped rather than having long lines, but that's not a blocker.

Before merging, I'd like someone with a Darwin system to confirm this works for them; that's not a build I'm able to complete.

Finally, I note #579716 covers some of the same content as this PR. This PR has a bunch of additional changes not included there, so even if that one gets merged first, it might still be worth us merging this one as well.

## [`npb`](https://github.com/samestep/npb/tree/v1.2.1) · 5d2b81a7a3be3e2f832879028e4d60abbf58e9a0 → 5d2b81a7a3be3e2f832879028e4d60abbf58e9a0\*

Expand this for a reproducible command.
```sh
npb --base 5d2b81a7a3be3e2f832879028e4d60abbf58e9a0 --head 5d2b81a7a3be3e2f832879028e4d60abbf58e9a0 --patch /dev/stdin -p gitMinimal -p git -p gitSVN -p gitFull -s x86_64-linux <<'PATCH'
diff --git a/pkgs/by-name/gi/git/package.nix b/pkgs/by-name/gi/git/package.nix
index 3b1d0f57ad8e..43be9ced1c7a 100644
--- a/pkgs/by-name/gi/git/package.nix
+++ b/pkgs/by-name/gi/git/package.nix
@@ -53,6 +53,7 @@
   doInstallCheck ? !stdenv.hostPlatform.isDarwin, # extremely slow on darwin
   tests,
   testers,
+  runCommand,
   rustSupport ? lib.meta.availableOn stdenv.hostPlatform rustc,
   cargo,
   rustc,
@@ -253,7 +254,10 @@ stdenv.mkDerivation (finalAttrs: {
     "NO_INET_NTOP="
     "NO_INET_PTON="
   ]
-  ++ (if stdenv.hostPlatform.isDarwin then [ "NO_APPLE_COMMON_CRYPTO=1" ] else [ "sysconfdir=/etc" ])
+  ++ lib.optional stdenv.hostPlatform.isDarwin "NO_APPLE_COMMON_CRYPTO=1"
+  ++ [ "sysconfdir=/etc" ]
+  # Read the packaged defaults, which include /etc/gitconfig after them.
+  ++ lib.optional osxkeychainSupport "ETC_GITCONFIG=${placeholder "out"}/etc/gitconfig"
   ++ lib.optionals stdenv.hostPlatform.isMusl [
     "NO_SYS_POLL_H=1"
     "NO_GETTEXT=YesPlease"
@@ -470,11 +474,15 @@ stdenv.mkDerivation (finalAttrs: {
       ''
   )
   + lib.optionalString osxkeychainSupport ''
-    # enable git-credential-osxkeychain on darwin if desired (default)
+    # git reads this file as its system config. It sets the keychain default
+    # and then includes /etc/gitconfig, so settings there override it.
+    # git ignores the include if /etc/gitconfig does not exist.
     mkdir -p $out/etc
     cat > $out/etc/gitconfig << EOF
     [credential]
       helper = osxkeychain
+    [include]
+      path = /etc/gitconfig
     EOF
   ''
   + ''
@@ -638,6 +646,29 @@ stdenv.mkDerivation (finalAttrs: {
         doInstallCheck = true;
       });
       buildbot-integration = nixosTests.buildbot;
+      system-config-paths =
+        runCommand "git-system-config-paths" { nativeBuildInputs = [ finalAttrs.finalPackage ]; }
+          ''
+            export HOME=$TMPDIR
+            unset GIT_CONFIG_SYSTEM GIT_CONFIG_GLOBAL
+            [ "$(git var GIT_ATTR_SYSTEM)" = /etc/gitattributes ]
+            ${
+              if osxkeychainSupport then
+                ''
+                  [ "$(git var GIT_CONFIG_SYSTEM)" = ${finalAttrs.finalPackage}/etc/gitconfig ]
+                  cfg="git config --system --no-includes"
+                  [ "$($cfg --get-all credential.helper)" = osxkeychain ]
+                  [ "$($cfg --get-all include.path)" = /etc/gitconfig ]
+                  # the include comes after the defaults, so /etc/gitconfig wins
+                  [ "$($cfg --name-only --list | tail -n1)" = include.path ]
+                ''
+              else
+                ''
+                  [ "$(git var GIT_CONFIG_SYSTEM)" = /etc/gitconfig ]
+                ''
+            }
+            touch $out
+          '';
     }
     // lib.optionalAttrs svnSupport {
       git-svn-version = testers.testVersion {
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

✅ → ✅ · 82 packages (25 unique)
- `git.tests.buildbot-integration` = `gitSVN.tests.buildbot-integration` = `gitFull.tests.buildbot-integration` = `gitMinimal.tests.buildbot-integration`
- `git.tests.cached-prefetch-avoids-fetch` = `gitSVN.tests.cached-prefetch-avoids-fetch` = `gitFull.tests.cached-prefetch-avoids-fetch` = `gitMinimal.tests.cached-prefetch-avoids-fetch`
- `git.tests.collect-rev` = `gitSVN.tests.collect-rev` = `gitFull.tests.collect-rev` = `gitMinimal.tests.collect-rev`
- `git.tests.describe-tag` = `gitSVN.tests.describe-tag` = `gitFull.tests.describe-tag` = `gitMinimal.tests.describe-tag`
- `git.tests.dumb-http-signed-tag` = `gitSVN.tests.dumb-http-signed-tag` = `gitFull.tests.dumb-http-signed-tag` = `gitMinimal.tests.dumb-http-signed-tag`
- `git.tests.fetchTags` = `gitSVN.tests.fetchTags` = `gitFull.tests.fetchTags` = `gitMinimal.tests.fetchTags`
- `git.tests.leave-git` = `gitSVN.tests.leave-git` = `gitFull.tests.leave-git` = `gitMinimal.tests.leave-git`
- `git.tests.prefetch-git-no-add-path` = `gitSVN.tests.prefetch-git-no-add-path` = `gitFull.tests.prefetch-git-no-add-path` = `gitMinimal.tests.prefetch-git-no-add-path`
- `git.tests.rootDir` = `gitSVN.tests.rootDir` = `gitFull.tests.rootDir` = `gitMinimal.tests.rootDir`
- `git.tests.simple-tag` = `gitSVN.tests.simple-tag` = `gitFull.tests.simple-tag` = `gitMinimal.tests.simple-tag`
- `git.tests.simple` = `gitSVN.tests.simple` = `gitFull.tests.simple` = `gitMinimal.tests.simple`
- `git.tests.sparseCheckoutNonConeMode` = `gitSVN.tests.sparseCheckoutNonConeMode` = `gitFull.tests.sparseCheckoutNonConeMode` = `gitMinimal.tests.sparseCheckoutNonConeMode`
- `git.tests.sparseCheckout` = `gitSVN.tests.sparseCheckout` = `gitFull.tests.sparseCheckout` = `gitMinimal.tests.sparseCheckout`
- `git.tests.submodule-deep` = `gitSVN.tests.submodule-deep` = `gitFull.tests.submodule-deep` = `gitMinimal.tests.submodule-deep`
- `git.tests.submodule-leave-git-deep` = `gitSVN.tests.submodule-leave-git-deep` = `gitFull.tests.submodule-leave-git-deep` = `gitMinimal.tests.submodule-leave-git-deep`
- `git.tests.submodule-leave-git` = `gitSVN.tests.submodule-leave-git` = `gitFull.tests.submodule-leave-git` = `gitMinimal.tests.submodule-leave-git`
- `git.tests.submodule-revision-count` = `gitSVN.tests.submodule-revision-count` = `gitFull.tests.submodule-revision-count` = `gitMinimal.tests.submodule-revision-count`
- `git.tests.submodule-simple` = `gitSVN.tests.submodule-simple` = `gitFull.tests.submodule-simple` = `gitMinimal.tests.submodule-simple`
- `git.tests.withGitConfig` = `gitSVN.tests.withGitConfig` = `gitFull.tests.withGitConfig` = `gitMinimal.tests.withGitConfig`
- `gitFull.tests.git-svn-version`
- `gitFull`
- `gitMinimal`
- `gitSVN.tests.git-svn-version`
- `gitSVN`
- `git`

➖ → ✅ · 4 packages
- `git.tests.system-config-paths`
- `gitFull.tests.system-config-paths`
- `gitMinimal.tests.system-config-paths`
- `gitSVN.tests.system-config-paths`
