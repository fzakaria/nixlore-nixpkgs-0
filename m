From: "me-and" <me-and@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gitMinimal: enable rust support
Date: Wed, 30 Sep 2026 19:48:12 +0000
Message-ID: <567405.r5371195499@nixpkgs.nixlore.dev>
In-Reply-To: <567405@nixpkgs.nixlore.dev>
References: <567405@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/567405#pullrequestreview-5371195499
X-GitHub-Login: me-and
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

Turns out Firefox and Thunderbird are *colossal* pains to build.  And were probably unnecessary, but I figured I'd run the full `cargo.passthru.tests` suite.

Code changes look good to me, and no new failures in any of the packages I've tested.

## [`npb`](https://github.com/samestep/npb/tree/v1.1.3) · f45c6f04c2f013f004bf94e284e95d72898d9393 → 6e9e4313d59bb75af147f04e14c65121711cd71b

Expand this for a reproducible command.
```sh
npb --base f45c6f04c2f013f004bf94e284e95d72898d9393 --head 6e9e4313d59bb75af147f04e14c65121711cd71b -p gitMinimal -p wasilibc -p python3.pkgs.hatch-vcs -p python3Full.pkgs.hatch-vcs -p python311.pkgs.hatch-vcs -p python311Full.pkgs.hatch-vcs -p python312.pkgs.hatch-vcs -p python312Full.pkgs.hatch-vcs -p python313.pkgs.hatch-vcs -p python313Full.pkgs.hatch-vcs -p python314.pkgs.hatch-vcs -p python314Full.pkgs.hatch-vcs -p python315.pkgs.hatch-vcs -p python315Full.pkgs.hatch-vcs -p python313FreeThreading.pkgs.hatch-vcs -p python314FreeThreading.pkgs.hatch-vcs -p python315FreeThreading.pkgs.hatch-vcs -p pypy3.pkgs.hatch-vcs -p pypy310.pkgs.hatch-vcs -p pypy311.pkgs.hatch-vcs -p cargo -s x86_64-linux
```
Expand this for a legend of all symbols below.
- ✅ = successfully built
- ❌ = failed to build
- 🚫 = dependency failed to build
- ❔ = couldn't try to build
- ⏩ = failed to evaluate
- ➖ = doesn't exist

### `x86_64-linux`

➖ → 🚫 · 1 package
- `pypy310.pkgs.hatch-vcs.tests.withChecks`

🚫 → 🚫 · 1 package
- `pypy310.pkgs.hatch-vcs`

⏩ → ⏩ · 1 package
- `wasilibc`

➖ → ➖ · 6 packages (1 unique)
- `python3Full.pkgs.hatch-vcs` = `python311Full.pkgs.hatch-vcs` = `python312Full.pkgs.hatch-vcs` = `python313Full.pkgs.hatch-vcs` = `python314Full.pkgs.hatch-vcs` = `python315Full.pkgs.hatch-vcs`

✅ → ✅ · 37 packages (35 unique)
- `cargo.tests.fd`
- `cargo.tests.firefox`
- `cargo.tests.ripgrep`
- `cargo.tests.thunderbird`
- `cargo.tests.wezterm`
- `cargo`
- `gitMinimal.tests.buildbot-integration`
- `gitMinimal.tests.cached-prefetch-avoids-fetch`
- `gitMinimal.tests.collect-rev`
- `gitMinimal.tests.describe-tag`
- `gitMinimal.tests.dumb-http-signed-tag`
- `gitMinimal.tests.fetchTags`
- `gitMinimal.tests.leave-git`
- `gitMinimal.tests.prefetch-git-no-add-path`
- `gitMinimal.tests.rootDir`
- `gitMinimal.tests.simple-tag`
- `gitMinimal.tests.simple`
- `gitMinimal.tests.sparseCheckoutNonConeMode`
- `gitMinimal.tests.sparseCheckout`
- `gitMinimal.tests.submodule-deep`
- `gitMinimal.tests.submodule-leave-git-deep`
- `gitMinimal.tests.submodule-leave-git`
- `gitMinimal.tests.submodule-revision-count`
- `gitMinimal.tests.submodule-simple`
- `gitMinimal.tests.withGitConfig`
- `gitMinimal`
- `pypy3.pkgs.hatch-vcs` = `pypy311.pkgs.hatch-vcs`
- `python3.pkgs.hatch-vcs` = `python314.pkgs.hatch-vcs`
- `python311.pkgs.hatch-vcs`
- `python312.pkgs.hatch-vcs`
- `python313.pkgs.hatch-vcs`
- `python313FreeThreading.pkgs.hatch-vcs`
- `python314FreeThreading.pkgs.hatch-vcs`
- `python315.pkgs.hatch-vcs`
- `python315FreeThreading.pkgs.hatch-vcs`

➖ → ✅ · 11 packages (9 unique)
- `pypy3.pkgs.hatch-vcs.tests.withChecks` = `pypy311.pkgs.hatch-vcs.tests.withChecks`
- `python3.pkgs.hatch-vcs.tests.withChecks` = `python314.pkgs.hatch-vcs.tests.withChecks`
- `python311.pkgs.hatch-vcs.tests.withChecks`
- `python312.pkgs.hatch-vcs.tests.withChecks`
- `python313.pkgs.hatch-vcs.tests.withChecks`
- `python313FreeThreading.pkgs.hatch-vcs.tests.withChecks`
- `python314FreeThreading.pkgs.hatch-vcs.tests.withChecks`
- `python315.pkgs.hatch-vcs.tests.withChecks`
- `python315FreeThreading.pkgs.hatch-vcs.tests.withChecks`

Reviewed-by: me-and <me-and@users.noreply.github.com>
