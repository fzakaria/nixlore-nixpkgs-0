From: "me-and" <me-and@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Identify blocking issues and build failures for Git v3
Date: Thu, 08 Oct 2026 15:22:26 +0000
Message-ID: <571767.c6063162259@nixpkgs.nixlore.dev>
In-Reply-To: <571767@nixpkgs.nixlore.dev>
References: <571767@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/571767#issuecomment-6063162259
X-GitHub-Login: me-and
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Testing to see what fails with `gitMinimal` and its tests as below, edited to add references to the causes of the failures.

## [`npb`](https://github.com/samestep/npb/tree/v1.1.3) · 847c87de24b991b6dacf9eb8fe8c2cd0b89d4c96 → 847c87de24b991b6dacf9eb8fe8c2cd0b89d4c96\*

Expand this for a reproducible command.
```sh
npb --base 847c87de24b991b6dacf9eb8fe8c2cd0b89d4c96 --head 847c87de24b991b6dacf9eb8fe8c2cd0b89d4c96 --patch /dev/stdin -p gitMinimal -s x86_64-linux <<'PATCH'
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

✅ → ❌ · 5 packages
All due to #571319

- `gitMinimal.tests.fetchTags`
- `gitMinimal.tests.leave-git`
- `gitMinimal.tests.submodule-deep`
- `gitMinimal.tests.submodule-leave-git-deep`
- `gitMinimal.tests.submodule-leave-git`

✅ → 🚫 · 2 packages
All due to #571330, #571745, #571765

- `gitMinimal.tests.cached-prefetch-avoids-fetch`
- `gitMinimal.tests.prefetch-git-no-add-path`

✅ → ✅ · 13 packages
- `gitMinimal.tests.buildbot-integration`
- `gitMinimal.tests.collect-rev`
- `gitMinimal.tests.describe-tag`
- `gitMinimal.tests.dumb-http-signed-tag`
- `gitMinimal.tests.rootDir`
- `gitMinimal.tests.simple-tag`
- `gitMinimal.tests.simple`
- `gitMinimal.tests.sparseCheckoutNonConeMode`
- `gitMinimal.tests.sparseCheckout`
- `gitMinimal.tests.submodule-revision-count`
- `gitMinimal.tests.submodule-simple`
- `gitMinimal.tests.withGitConfig`
- `gitMinimal`
