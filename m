From: "DerGuteMoritz" <DerGuteMoritz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] chickenPackages_6: init at 6.0.0
Date: Wed, 02 Sep 2026 08:34:41 +0000
Message-ID: <552047.r5087059812@nixpkgs.nixlore.dev>
In-Reply-To: <552047@nixpkgs.nixlore.dev>
References: <552047@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/552047#pullrequestreview-5087059812
X-GitHub-Login: DerGuteMoritz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@Xophmeister LGTM overall, thanks! Just left a few nits as review comments.

> Each release directory is down to those two files plus a ~20 line `default.nix`, and git records the shared files as renames out of `5/`, so the diff reads as the two releases converging rather than as new code. 

Much tidier :+1: Another nit FYI: git doesn't record diffs/renames, only whole file trees. Diffs are produced on demand and can be parameterized. For example, you can control the similarity threshold for detecting renames via the `git diff --find-renames` option.

> Aligning the two expressions changes CHICKEN 5 in three ways that are worth a look, all described in the commit message:
> 
>     * the bootstrap stage is gone — it is a leftover of the CHICKEN 4 expression, which patches Scheme sources and so needs a working CHICKEN to regenerate the C files, whereas CHICKEN 5 needs no patch and ships the generated C;

Very well, another tidying up of historical cruft :+1: 

 
>     * `checkTarget = "check"` is set, which means CHICKEN 5's test suite actually runs for the first time. The generic check phase probes for the target with a bare `make`, which fails for both releases because `PLATFORM` is only in `makeFlags`, so the suite was being silently skipped. It passes — 76 sections, 12 minutes, with the two tests `postPatch` disables still disabled;

Nice! 


 
> CHICKEN 4 is left out, for the reasons @DerGuteMoritz gave. Happy to prepare the `meta.problems.removal` flag as a separate PR if you want it.

Feel free! Meanwhile, I noticed that `ugarit` is still using C4 and is exported as a first-class package rather than via `chickenPackages_4`. It looks pretty much unmaintained itself, though. I'll try to ping its author to see whether he has any plans to port it to C6.


> @DerGuteMoritz — both of your `eggDerivation` comments are in, in [a07c65f](https://github.com/NixOS/nixpkgs/commit/a07c65fe40ef2e20b7b613482400271b06a254b3): `$CHICKEN_REPOSITORY_PATH` is off the wrapped `PATH`, and the egg cache export happens once in the build phase rather than in both. `csm` still runs on both releases.

:100: 

> **This all rebuilds every CHICKEN 5 egg**, since they share the egg builder — around 900 packages with the compilers and the CHICKEN 6 set. That is over the 500 rule of thumb in CONTRIBUTING.md, so **I have retargeted this PR from `master` to `staging`** and rebased onto the merge base accordingly. I built the CHICKEN 5 set locally against the shared builder first: all 607 eggs that are not already broken or restricted to another platform build, with no failures, so this should be a no-op for what those packages contain.

Agreed.

> Only `feathers` is still broken, whose tarball contains no sources.

I've pinged Felix about this. Could be a technical issue with the egg index. 

> _Disclosure: this comment, the pull request description and the commits were produced with Claude Code (primary model: `claude-opus-5[1m]`), reviewed by me before posting. The commits carry `Assisted-by:` trailers per the [automation/AI policy](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#automationai-policy)._

_Disclosure: only organically grown brains were used in producing this review._
