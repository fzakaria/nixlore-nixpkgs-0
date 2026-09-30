From: "pyrox0" <pyrox0@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/5] openjdk/generic.nix: Refactor
Date: Wed, 30 Sep 2026 17:19:03 +0000
Message-ID: <568738@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/568738
X-GitHub-Login: pyrox0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit


This is a pretty big refactor as part of my effort to bootstrap openjdk. I've found that in general, something nice to have would be a cleaner `generic.nix`, as adding even more conditionals and patches to that has been fraught and time-consuming, with lots of false-positives. Therefore, I've gone ahead and cleaned it up to the best of my ability

Key Details:
* Refactored patch definitions out into a separate file, modeled on LLVM's patches file, but with some changes for the OpenJDK usecase. For instance, while LLVM's has to do patches per-subproject, we are free to simply automatically construct a list of patches for a specific version, since we don't have to worry about separate subprojects.
  * LLVM's patches builder is also slightly non-optimal in my eyes, as there's no way to specify a patch should apply to only a single version, nor to use `fetchpatch` either. Therefore, I've implemented both of those, along with changing the lower bound constraint to be named `atLeast`, instead of `after`[^1][^2]
* All the patches have been accordingly moved to the filenames the patch builder expects, with no changes to their content.
* The `openjdk_jfx` and `jdk-bootstrap` attributes are now built directly from the `featureVersion`, as this allows them to be automatically constructed, which helps significantly as an eye towards future bootstrap efforts, since there would need to be a line per version added to `jdk-bootstrap`, which adds up when I'm adding ~20 new versions since we need to build intermediates. I figured that if I was doing that, I should do the same for `openjdk_jfx`, and I've checked and this does not change the behavior of either. This will need some slight refactoring once I get around to bootstrapping, but this should make it easier to change.
  * Further, there's no need to pull each individual version of temurin-bin or openjfx in now, since they're just taken from `javaPackages`, which again cuts down on maintainance burden.
* Finally, I've added some convenience functions to the file to assist with easier version comparisons. You'll notice that they are less verbose and I find them simpler to reason about, though note that the `between` function has the same issue as the patches where it is inclusive at the lower end and exclusive at the top end.

I have done the best I can to check all these changes, including ensuring it doesn't break eval, as well as making sure that the throws for unsupported openjfx still function as they should. Ideally, this is a zero-rebuild change as the list of patches and all conditionals should be exactly equal, so this could be sent to the master branch instead, but I'm targeting this to staging to be safe.[^3]

Some future work I have in mind is to do a similar refactor of the `NIX_CFLAGS_COMPILE` and `configureFlags`, but that needs a different design that I'm gonna have to think about some more.

Finally, just want to shout out @whispersofthedawn for helping me out with this, including the suggestion of looking at LLVM's patch builder for inspiration. Fae has been very helpful in getting this work done.

I also wasn't able to run nixpkgs-review on this, but there should not be any regressions or improvements.

I used no AI or LLM tools in creating this work.

  [^1]: Since this version is passed to `versionAtLeast`, it makes more sense to call it `atLeast` since it is inclusive at the lower end, i.e `atLeast = "8";` is equal to `version >= 8`, whereas LLVM's implies `version > 8`(note it's greater, not greater-than-or-equal-to).
  [^2]: I've kept their "not past this version" predicate named `before`, as it is **exclusive** at the upper end, i.e `before = "9";` means `version < 9`, not `version <= 9`.
  [^3]: This also includes checking eval performance impacts, and from [what I can tell](https://github.com/pyrox0/nixpkgs/actions/runs/36598050875/attempts/1#summary-109509839415), this does not have a significant impact to evaluation performance(timings are obviously unstable, but the other numbers are ones I'm personally happy with considering the maintainance burden decrease for the future.) There are probably some small fixes to improve the performance of this, but I'm not a nix wizard so I'll leave that to someone else, as that may also impact the readability of the code.

## Things done

- Built on platform:
  - [x] x86_64-linux
  - [ ] aarch64-linux
  - [ ] aarch64-darwin
- Tested, as applicable:
  - [ ] [NixOS tests] in [nixos/tests].
  - [ ] [Package tests] at `passthru.tests`.
  - [ ] Tests in [lib/tests] or [pkgs/test] for functions and "core" functionality.
- [ ] Ran `nixpkgs-review` on this PR. See [nixpkgs-review usage].
- [x] Tested basic functionality of all binary files, usually in `./result/bin/`.
- Nixpkgs Release Notes
  - [ ] Package update: when the change is major or breaking.
- NixOS Release Notes
  - [ ] Module addition: when adding a new NixOS module.
  - [ ] Module update: when the change is significant.
- [x] Fits [CONTRIBUTING.md], [pkgs/README.md], [maintainers/README.md] and other READMEs.
- [x] Follows the [automation/AI policy].

[NixOS tests]: https://nixos.org/manual/nixos/unstable/index.html#sec-nixos-tests
[Package tests]: https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md#package-tests
[nixpkgs-review usage]: https://github.com/Mic92/nixpkgs-review#usage

[CONTRIBUTING.md]: https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md
[automation/AI policy]: https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#automationai-policy
[lib/tests]: https://github.com/NixOS/nixpkgs/blob/master/lib/tests
[maintainers/README.md]: https://github.com/NixOS/nixpkgs/blob/master/maintainers/README.md
[nixos/tests]: https://github.com/NixOS/nixpkgs/blob/master/nixos/tests
[pkgs/README.md]: https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md
[pkgs/test]: https://github.com/NixOS/nixpkgs/blob/master/pkgs/test

---
GitHub: https://github.com/NixOS/nixpkgs/pull/568738
base-commit: f7d3a77892aabd9dd9c9f4dcfa83b097369fb006
