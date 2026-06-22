From: "britter" <britter@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] maven: provide default plugins per Maven version to buildMavenPackage
Date: Mon, 22 Jun 2026 13:33:20 +0000
Message-ID: <527061.c4768843632@nixpkgs.nixlore.dev>
In-Reply-To: <527061@nixpkgs.nixlore.dev>
References: <527061@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/527061#issuecomment-4768843632
X-GitHub-Login: britter
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Closing thought after digging into @FliegendeWurst's concern, because I think it runs deeper than the FOD-rebuild edge case.

This approach doesn't actually keep `mvnHash` correct, it just stops the build from failing when it's stale. A maven FOD's output path is content-addressed by `mvnHash` alone, so when Maven is bumped the FOD derivation changes but its output path does not, and Nix substitutes the old FOD from cache.nixos.org rather than rebuilding it. The `mvnHash` therefore stays pinned to a FOD that was built under the *old* Maven.

That staleness already exists today; the difference is how it manifests:

- **Today:** bump Maven, the offline main build can't find the new default plugin in the cached old FOD, and the build breaks. That breakage is loud, localized, and self-correcting (recompute `mvnHash`, which rebuilds the FOD under the new Maven). A Maven-bump PR's `nixpkgs-review` shows you exactly which hashes are stale.
- **With this PR:** the main build merges `defaultPluginsRepo`, finds the new plugin, and passes. The `mvnHash` stays stale, the old FOD is reused indefinitely, and `nixpkgs-review` on the bump goes green.

So we convert an honest, self-announcing, self-correcting failure into a green check that is only green because the binary cache is papering over hashes that no longer reproduce from source. We also lose the signal we currently rely on to know which hashes need updating, and the staleness accumulates silently until a FOD has to be rebuilt (cache miss, `--option substitute false`, fully offline), at which point it fails with no recent pointer to the cause.

I also tried to decouple the FOD from the Maven version by stripping the default plugins out of it after the build. That is not achievable: the default plugins pull in version-specific transitive closures (guava, the `maven-*` API jars, shared parent POMs, and so on) that are not enumerated in `defaultPluginsRepo` and overlap with genuine project dependencies, so the FOD hash stays Maven-coupled regardless. Concretely, stripping and rebuilding `kotlin-interactive-shell`'s deps under 3.9.12 vs 3.9.16 still produced different hashes, differing by ~70 transitive-dependency files.

Given all this, I'm no longer convinced this is the right approach. It buys "no recompute on bump" by trading away a correctness signal that is arguably more valuable than the convenience. The honest paths forward look like pinning plugin versions (already recommended in the docs above) and/or tooling to recompute the hashes on a bump, rather than masking the staleness.

I'll leave this open rather than close it, in case it sparks ideas for a better approach. Feedback very welcome.
