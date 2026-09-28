From: "me-and" <me-and@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] git: add `withBreakingChanges` override parameter
Date: Mon, 28 Sep 2026 11:50:03 +0000
Message-ID: <567771.c5869253948@nixpkgs.nixlore.dev>
In-Reply-To: <567771@nixpkgs.nixlore.dev>
References: <567771@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/567771#issuecomment-5869253948
X-GitHub-Login: me-and
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

And some new failures, as expected, with breaking changes enabled...

## [`npb`](https://github.com/samestep/npb/tree/v1.1.3) · 8d5d270900d3fc75655ea2d9d248b234f6631439 → 847c87de24b991b6dacf9eb8fe8c2cd0b89d4c96\*

Expand this for a reproducible command.
```sh
npb --base 8d5d270900d3fc75655ea2d9d248b234f6631439 --head 847c87de24b991b6dacf9eb8fe8c2cd0b89d4c96 --patch /dev/stdin -p gitMinimal -p git -p gitSVN -p gitFull -s x86_64-linux <<'PATCH'
diff --git a/pkgs/by-name/gi/git/package.nix b/pkgs/by-name/gi/git/package.nix
index 9c656cbfa85a..ff171f19aecc 100644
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

✅ → ❌ · 20 packages (5 unique)
- `git.tests.fetchTags` = `gitSVN.tests.fetchTags` = `gitFull.tests.fetchTags` = `gitMinimal.tests.fetchTags`
- `git.tests.leave-git` = `gitSVN.tests.leave-git` = `gitFull.tests.leave-git` = `gitMinimal.tests.leave-git`
- `git.tests.submodule-deep` = `gitSVN.tests.submodule-deep` = `gitFull.tests.submodule-deep` = `gitMinimal.tests.submodule-deep`
- `git.tests.submodule-leave-git-deep` = `gitSVN.tests.submodule-leave-git-deep` = `gitFull.tests.submodule-leave-git-deep` = `gitMinimal.tests.submodule-leave-git-deep`
- `git.tests.submodule-leave-git` = `gitSVN.tests.submodule-leave-git` = `gitFull.tests.submodule-leave-git` = `gitMinimal.tests.submodule-leave-git`

✅ → 🚫 · 8 packages (2 unique)
- `git.tests.cached-prefetch-avoids-fetch` = `gitSVN.tests.cached-prefetch-avoids-fetch` = `gitFull.tests.cached-prefetch-avoids-fetch` = `gitMinimal.tests.cached-prefetch-avoids-fetch`
- `git.tests.prefetch-git-no-add-path` = `gitSVN.tests.prefetch-git-no-add-path` = `gitFull.tests.prefetch-git-no-add-path` = `gitMinimal.tests.prefetch-git-no-add-path`

✅ → ✅ · 54 packages (18 unique)
- `git.tests.buildbot-integration` = `gitSVN.tests.buildbot-integration` = `gitFull.tests.buildbot-integration` = `gitMinimal.tests.buildbot-integration`
- `git.tests.collect-rev` = `gitSVN.tests.collect-rev` = `gitFull.tests.collect-rev` = `gitMinimal.tests.collect-rev`
- `git.tests.describe-tag` = `gitSVN.tests.describe-tag` = `gitFull.tests.describe-tag` = `gitMinimal.tests.describe-tag`
- `git.tests.dumb-http-signed-tag` = `gitSVN.tests.dumb-http-signed-tag` = `gitFull.tests.dumb-http-signed-tag` = `gitMinimal.tests.dumb-http-signed-tag`
- `git.tests.rootDir` = `gitSVN.tests.rootDir` = `gitFull.tests.rootDir` = `gitMinimal.tests.rootDir`
- `git.tests.simple-tag` = `gitSVN.tests.simple-tag` = `gitFull.tests.simple-tag` = `gitMinimal.tests.simple-tag`
- `git.tests.simple` = `gitSVN.tests.simple` = `gitFull.tests.simple` = `gitMinimal.tests.simple`
- `git.tests.sparseCheckoutNonConeMode` = `gitSVN.tests.sparseCheckoutNonConeMode` = `gitFull.tests.sparseCheckoutNonConeMode` = `gitMinimal.tests.sparseCheckoutNonConeMode`
- `git.tests.sparseCheckout` = `gitSVN.tests.sparseCheckout` = `gitFull.tests.sparseCheckout` = `gitMinimal.tests.sparseCheckout`
- `git.tests.submodule-revision-count` = `gitSVN.tests.submodule-revision-count` = `gitFull.tests.submodule-revision-count` = `gitMinimal.tests.submodule-revision-count`
- `git.tests.submodule-simple` = `gitSVN.tests.submodule-simple` = `gitFull.tests.submodule-simple` = `gitMinimal.tests.submodule-simple`
- `git.tests.withGitConfig` = `gitSVN.tests.withGitConfig` = `gitFull.tests.withGitConfig` = `gitMinimal.tests.withGitConfig`
- `gitFull.tests.git-svn-version`
- `gitFull`
- `gitMinimal`
- `gitSVN.tests.git-svn-version`
- `gitSVN`
- `git`
