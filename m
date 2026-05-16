From: "emilazy" <emilazy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pkgs/README: document deprecation-before-removal guidelines
Date: Sat, 16 May 2026 19:27:27 +0000
Message-ID: <520061.r4304131503@nixpkgs.nixlore.dev>
In-Reply-To: <520061@nixpkgs.nixlore.dev>
References: <520061@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/520061#pullrequestreview-4304131503
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(Responding in a personal capacity, this is not a Nixpkgs core team position.)

I think this policy is too strict as written.

In practice, every release of Nixpkgs is going to have to drop a non‐trivial number of packages for reasons of security or being broken. NixOS modules also frequently have to give migration instructions as errors due to the issues with renaming options in submodules. And since the upstream software we package inevitably makes breaking changes every release, even if we had a perfectly phased system of warnings for our entire stack, people would still need to prepare for a release, check at least some release notes, and prepare to potentially do some migration work or deal with removed functionality.

Given that reality, I’m not sure it makes sense to be so prescriptive about insisting on warnings. It’s already quite a thankless task to do the kind of work that keeps Nixpkgs healthy and that inevitably involves dropping packages along the way; as written, this policy would not be possible to follow in practice and would multiply the labour expected of people doing that work.

For instance, it’s currently not really feasible to make a package that isn’t just an alias warn, because our CI enforces that evaluating Nixpkgs doesn’t cause evaluation warnings. The new `meta.problems` machinery would hopefully help make this viable, but that would require some work to make it a seamless flow and not trigger in CI, and I’m not sure it handles the issues with spamming `nix search` etc. that my `warnAlias` hack attempts to partially work around. (We’d also have to be careful to still check the *conditions* in CI, lest we ship eval errors to users.)

Additionally, even if `meta.problems` worked for that, we don’t have a good way of automatically turning a package with a warning into an error. `maintainers/scripts/remove-old-aliases.py` can handle it for `pkgs/top-level/aliases.nix`, but the most relevant case is packages that don’t immediately become an alias, and not every alias is in the top‐level file either. (It’s also a somewhat flaky script, although it’s gotten better recently.)

I was collaborating with wolfgangwalther on ways to better do an automatic staged deprecation process, of which https://github.com/NixOS/nixpkgs/pull/442066 was an early iteration, but it requires substantial design and implementation work to do smoothly; I don’t think it’s reasonable to expect people to come back after 6 months manually After all, the primary reason packages get removed is because they’re broken, insecure, or causing maintenance burden. A removal process that amplifies toil would be bad for Nixpkgs maintenance on the whole; if we can make it low‐cost to offer a gentler deprecation period for users where it doesn’t pose other burdens, that would be great, but it’ll require active work to make that possible rather than just burdening contributors or decreasing the health of the package set by preventing the removal of things that are causing maintenance problems.
