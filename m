From: "Xophmeister" <Xophmeister@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] chickenPackages_6: init at 6.0.0
Date: Tue, 01 Sep 2026 16:52:23 +0000
Message-ID: <552047.c5497394796@nixpkgs.nixlore.dev>
In-Reply-To: <552047@nixpkgs.nixlore.dev>
References: <552047@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/552047#issuecomment-5497394796
X-GitHub-Login: Xophmeister
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@corngood @DerGuteMoritz — the common basis is done, in f4fd6a041e46. CHICKEN 5 and 6 now share `pkgs/development/compilers/chicken/common/{chicken.nix,default.nix,eggDerivation.nix,read-egg.scm,setup-hook.sh,update.sh}`, parameterised by the version, the egg binary version and the release's `deps.toml`/`overrides.nix`. Each release directory is down to those two files plus a ~20 line `default.nix`, and git records the shared files as renames out of `5/`, so the diff reads as the two releases converging rather than as new code. You were right that there was almost nothing to separate them.

Aligning the two expressions changes CHICKEN 5 in three ways that are worth a look, all described in the commit message:

* the bootstrap stage is gone — it is a leftover of the CHICKEN 4 expression, which patches Scheme sources and so needs a working CHICKEN to regenerate the C files, whereas CHICKEN 5 needs no patch and ships the generated C;
* `checkTarget = "check"` is set, which means CHICKEN 5's test suite actually runs for the first time. The generic check phase probes for the target with a bare `make`, which fails for both releases because `PLATFORM` is only in `makeFlags`, so the suite was being silently skipped. It passes — 76 sections, 12 minutes, with the two tests `postPatch` disables still disabled;
* the setup hook is generated from the binary version with `replaceVars` instead of being kept as one hand-edited copy per release.

CHICKEN 4 is left out, for the reasons @DerGuteMoritz gave. Happy to prepare the `meta.problems.removal` flag as a separate PR if you want it.

@DerGuteMoritz — both of your `eggDerivation` comments are in, in a07c65fe40ef: `$CHICKEN_REPOSITORY_PATH` is off the wrapped `PATH`, and the egg cache export happens once in the build phase rather than in both. `csm` still runs on both releases.

**This all rebuilds every CHICKEN 5 egg**, since they share the egg builder — around 900 packages with the compilers and the CHICKEN 6 set. That is over the 500 rule of thumb in CONTRIBUTING.md, so **I have retargeted this PR from `master` to `staging`** and rebased onto the merge base accordingly. I built the CHICKEN 5 set locally against the shared builder first: all 607 eggs that are not already broken or restricted to another platform build, with no failures, so this should be a no-op for what those packages contain.

@nagy — your `.egg` filter from #550864 is in the shared `update.sh`, since I had to regenerate the CHICKEN 6 set anyway and would otherwise have hit the same bogus entries. It is attributed in the commit message. That does mean `update.sh` has moved to `common/` and now takes the release as an argument (`./update.sh 5`), which will conflict with your PR — sorry. Yours is the older change and I am happy to rebase on top of it once it lands, if you would rather it went first. The CHICKEN 5 `deps.toml` is untouched here, so the two do not otherwise overlap.

While regenerating, upstream turned out to have ported 61 more eggs since August, taking CHICKEN 6 from 216 to 277. Two of the three eggs marked broken now build: `transducers` is unchanged, but `srfi-253`, its only moved dependency, went from 0.2.0 to 0.3.1 and its module resolves again. Only `feathers` is still broken, whose tarball contains no sources.

*Disclosure: this comment, the pull request description and the commits were produced with Claude Code (primary model: `claude-opus-5[1m]`), reviewed by me before posting. The commits carry `Assisted-by:` trailers per the [automation/AI policy](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#automationai-policy).*
