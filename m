From: "me-and" <me-and@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] git: support building from source repositories
Date: Mon, 16 Nov 2026 11:46:11 +0000
Message-ID: <570813.c6915516023@nixpkgs.nixlore.dev>
In-Reply-To: <570813@nixpkgs.nixlore.dev>
References: <570813@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/570813#issuecomment-6915516023
X-GitHub-Login: me-and
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

~Not ready to merge, at least until I work out why `git.tests.dumb-http-signed-tag` is now failing 😢~ *Turns out that was a transient build failure. Up-to-date build results below.*

`npb` results just building `git` and `pkgsCross.aarch64-multiplatform.git`:

## [`npb`](https://github.com/samestep/npb/tree/v1.2.1) · 5d2b81a7a3be3e2f832879028e4d60abbf58e9a0 → 7b02a6f0748c2790a163894a1a49890354ed08c9

Expand this for a reproducible command.
```sh
npb --base 5d2b81a7a3be3e2f832879028e4d60abbf58e9a0 --head 7b02a6f0748c2790a163894a1a49890354ed08c9 -p git -p pkgsCross.aarch64-multiplatform.git -s x86_64-linux
```
Expand this for a legend of all symbols below.
- ✅ = successfully built
- ❌ = failed to build
- 🚫 = dependency failed to build
- ❔ = couldn't try to build
- ⏩ = failed to evaluate
- ➖ = doesn't exist

### `x86_64-linux`

🚫 → 🚫 · 1 package
- `pkgsCross.aarch64-multiplatform.git.tests.prefetch-git-no-add-path`

✅ → ✅ · 38 packages
- `git.tests.buildbot-integration`
- `git.tests.cached-prefetch-avoids-fetch`
- `git.tests.collect-rev`
- `git.tests.describe-tag`
- `git.tests.dumb-http-signed-tag`
- `git.tests.fetchTags`
- `git.tests.leave-git`
- `git.tests.prefetch-git-no-add-path`
- `git.tests.rootDir`
- `git.tests.simple-tag`
- `git.tests.simple`
- `git.tests.sparseCheckoutNonConeMode`
- `git.tests.sparseCheckout`
- `git.tests.submodule-deep`
- `git.tests.submodule-leave-git-deep`
- `git.tests.submodule-leave-git`
- `git.tests.submodule-revision-count`
- `git.tests.submodule-simple`
- `git.tests.withGitConfig`
- `git`
- `pkgsCross.aarch64-multiplatform.git.tests.cached-prefetch-avoids-fetch`
- `pkgsCross.aarch64-multiplatform.git.tests.collect-rev`
- `pkgsCross.aarch64-multiplatform.git.tests.describe-tag`
- `pkgsCross.aarch64-multiplatform.git.tests.dumb-http-signed-tag`
- `pkgsCross.aarch64-multiplatform.git.tests.fetchTags`
- `pkgsCross.aarch64-multiplatform.git.tests.leave-git`
- `pkgsCross.aarch64-multiplatform.git.tests.rootDir`
- `pkgsCross.aarch64-multiplatform.git.tests.simple-tag`
- `pkgsCross.aarch64-multiplatform.git.tests.simple`
- `pkgsCross.aarch64-multiplatform.git.tests.sparseCheckoutNonConeMode`
- `pkgsCross.aarch64-multiplatform.git.tests.sparseCheckout`
- `pkgsCross.aarch64-multiplatform.git.tests.submodule-deep`
- `pkgsCross.aarch64-multiplatform.git.tests.submodule-leave-git-deep`
- `pkgsCross.aarch64-multiplatform.git.tests.submodule-leave-git`
- `pkgsCross.aarch64-multiplatform.git.tests.submodule-revision-count`
- `pkgsCross.aarch64-multiplatform.git.tests.submodule-simple`
- `pkgsCross.aarch64-multiplatform.git.tests.withGitConfig`
- `pkgsCross.aarch64-multiplatform.git`

and the same with an overlay to build from a source repo rather than a release tarball:

## [`npb`](https://github.com/samestep/npb/tree/v1.2.1) · 5d2b81a7a3be3e2f832879028e4d60abbf58e9a0 → 7b02a6f0748c2790a163894a1a49890354ed08c9

Expand this for a reproducible command.
```sh
npb --base 5d2b81a7a3be3e2f832879028e4d60abbf58e9a0 --head 7b02a6f0748c2790a163894a1a49890354ed08c9 --overlay 'final: prev: { git = prev.git.overrideAttrs { src = final.fetchFromGitHub { owner = "git"; repo = "git"; rev = "refs/heads/master"; hash = "sha256-3kNte2MGGO/8wLifTXlBzHVFq81QpX5tjlyZM0fvsv4="; }; }; gitMinimal = prev.gitMinimal.overrideAttrs { src = prev.git.src; }; }' -p git -p pkgsCross.aarch64-multiplatform.git -s x86_64-linux
```
Expand this for a legend of all symbols below.
- ✅ = successfully built
- ❌ = failed to build
- 🚫 = dependency failed to build
- ❔ = couldn't try to build
- ⏩ = failed to evaluate
- ➖ = doesn't exist

### `x86_64-linux`

🚫 → 🚫 · 1 package
- `pkgsCross.aarch64-multiplatform.git.tests.prefetch-git-no-add-path`

✅ → ✅ · 32 packages
- `git.tests.collect-rev`
- `git.tests.describe-tag`
- `git.tests.dumb-http-signed-tag`
- `git.tests.fetchTags`
- `git.tests.leave-git`
- `git.tests.rootDir`
- `git.tests.simple-tag`
- `git.tests.simple`
- `git.tests.sparseCheckoutNonConeMode`
- `git.tests.sparseCheckout`
- `git.tests.submodule-deep`
- `git.tests.submodule-leave-git-deep`
- `git.tests.submodule-leave-git`
- `git.tests.submodule-revision-count`
- `git.tests.submodule-simple`
- `git.tests.withGitConfig`
- `pkgsCross.aarch64-multiplatform.git.tests.collect-rev`
- `pkgsCross.aarch64-multiplatform.git.tests.describe-tag`
- `pkgsCross.aarch64-multiplatform.git.tests.dumb-http-signed-tag`
- `pkgsCross.aarch64-multiplatform.git.tests.fetchTags`
- `pkgsCross.aarch64-multiplatform.git.tests.leave-git`
- `pkgsCross.aarch64-multiplatform.git.tests.rootDir`
- `pkgsCross.aarch64-multiplatform.git.tests.simple-tag`
- `pkgsCross.aarch64-multiplatform.git.tests.simple`
- `pkgsCross.aarch64-multiplatform.git.tests.sparseCheckoutNonConeMode`
- `pkgsCross.aarch64-multiplatform.git.tests.sparseCheckout`
- `pkgsCross.aarch64-multiplatform.git.tests.submodule-deep`
- `pkgsCross.aarch64-multiplatform.git.tests.submodule-leave-git-deep`
- `pkgsCross.aarch64-multiplatform.git.tests.submodule-leave-git`
- `pkgsCross.aarch64-multiplatform.git.tests.submodule-revision-count`
- `pkgsCross.aarch64-multiplatform.git.tests.submodule-simple`
- `pkgsCross.aarch64-multiplatform.git.tests.withGitConfig`

🚫 → ✅ · 4 packages
- `git.tests.buildbot-integration`
- `git.tests.cached-prefetch-avoids-fetch`
- `git.tests.prefetch-git-no-add-path`
- `pkgsCross.aarch64-multiplatform.git.tests.cached-prefetch-avoids-fetch`

❌ → ✅ · 2 packages
- `git`
- `pkgsCross.aarch64-multiplatform.git`
