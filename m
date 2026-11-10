From: "me-and" <me-and@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] git: 2.56.0 -> 2.56.1
Date: Tue, 10 Nov 2026 21:12:35 +0000
Message-ID: <586339.c6779395992@nixpkgs.nixlore.dev>
In-Reply-To: <586339@nixpkgs.nixlore.dev>
References: <586339@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/586339#issuecomment-6779395992
X-GitHub-Login: me-and
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`npb` results for the main git packages + tests, with an overlay disabling the buildbot test, since that requires significantly more rebuilds.

## [`npb`](https://github.com/samestep/npb/tree/v1.2.1) · 4fe25e12eb9f4c744966dd3de5a05246cf098601 → e1bbd48f877b8517a500e2369b03eb689cee2865

Expand this for a reproducible command.
```sh
npb --base 4fe25e12eb9f4c744966dd3de5a05246cf098601 --head e1bbd48f877b8517a500e2369b03eb689cee2865 --overlay 'final: prev: { git = prev.git.overrideAttrs (prevAttrs: { passthru = prevAttrs.passthru // { tests = builtins.removeAttrs prevAttrs.passthru.tests [ "buildbot-integration" ]; }; }); }' -p gitMinimal -p git -p gitSVN -p gitFull -s x86_64-linux
```
Expand this for a legend of all symbols below.
- ✅ = successfully built
- ❌ = failed to build
- 🚫 = dependency failed to build
- ❔ = couldn't try to build
- ⏩ = failed to evaluate
- ➖ = doesn't exist

### `x86_64-linux`

✅ → ✅ · 78 packages (24 unique)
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
