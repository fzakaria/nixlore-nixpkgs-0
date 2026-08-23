From: "samestep" <samestep@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] {lixPackageSets.*.,}npb: init at 0-unstable-2026-07-27
Date: Sun, 23 Aug 2026 00:20:20 +0000
Message-ID: <546792.c5383341324@nixpkgs.nixlore.dev>
In-Reply-To: <546792@nixpkgs.nixlore.dev>
References: <546792@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/546792#issuecomment-5383341324
X-GitHub-Login: samestep
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Apologies for the long delay @dtomvan! I've now released [version 1.0.0 of `npb`](https://github.com/samestep/npb/releases/tag/v1.0.0). Could you update this PR in the following ways?

- change the title and commit message and version to 1.0.0
- provide values for the `GIT_BIN`/`NIX{,_STORE,_INSTANTIATE,_EVAL_JOBS}_BIN`/`NOM_BIN` environment variables which are now required at compile time
- replace `nix` with `nix-eval-jobs.nix`
- do shell completions via the new `--completions` flag
- remove the now-deleted `NPB_REV` environment variable

In #543008 we provided the compile-time binary-path environment variables via `lib.getExe`, but due to the way you're also providing `npb` for `lixPackageSets` here, it may make more sense to just provide strings like `"git"`/`"nom"`/etc and then make a wrapper similar to what you already have.
