From: "tomasz-feliksik" <tomasz-feliksik@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] openlogi: 0.3.4 -> 0.6.25, add Linux support
Date: Sun, 09 Aug 2026 16:52:55 +0000
Message-ID: <550846.c5232646659@nixpkgs.nixlore.dev>
In-Reply-To: <550846@nixpkgs.nixlore.dev>
References: <550846@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/550846#issuecomment-5232646659
X-GitHub-Login: tomasz-feliksik
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks for the quick review, @imcvampire!

One thing I'd like to confirm before this merges: **has this been built on `aarch64-darwin`?** I don't have a Mac, so the `nixpkgs-review` above covers `x86_64-linux` only, and CI evaluates Darwin without building the changed package.

I'm asking specifically rather than assuming, because the bump *removes* the Darwin icon generation: 0.6.x no longer ships `design/icon/openlogi.svg`, so the previous `preBuild` (`resvg` → `png2icns`) would fail on a missing file. Upstream has committed `crates/openlogi-gui/icon/AppIcon.icns` since 0.6.19, so `cargo-bundle` should consume it directly — which is why `resvg` and `libicns` are dropped from `nativeBuildInputs`.

I verified the `.icns` is present in the 0.6.23 tarball and that neither tool is needed to produce it. What I could **not** verify is that `cargo-bundle` still assembles a valid `.app` from it. That is the one claim in this PR with no build behind it, and it happens to be on the platform the package already supported.

If you or a committer with a Mac could run:

```
nixpkgs-review pr 550846 --post-result
```

that would close the gap. Happy to rework the Darwin path if something else moved there too.
