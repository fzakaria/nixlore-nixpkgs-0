From: "KaiStarkk" <KaiStarkk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: git-branchless (Rust)
Date: Wed, 01 Apr 2026 05:58:26 +0000
Message-ID: <437051.c4167669750@nixpkgs.nixlore.dev>
In-Reply-To: <437051@nixpkgs.nixlore.dev>
References: <437051@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/437051#issuecomment-4167669750
X-GitHub-Login: KaiStarkk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I ran into a follow-on packaging regression while trying to rebuild on current unstable.

The original immediate failure I saw was the builder trying to `cd /homeless-shelter`, which I worked around locally by setting `HOME=/build` for the derivation. After that, the actual nixpkgs packaging failure became visible:

```text
Running phase: patchPhase
can't find file to patch at input line 4
Perhaps you used the wrong -p or --strip option?
The text leading up to this was:
--------------------------
|diff --git a/src/lock.rs b/src/lock.rs
|--- a/src/lock.rs
|+++ b/src/lock.rs
--------------------------
File to patch:
```

This appears to be because the downstream `postPatch` in `pkgs/by-name/gi/git-branchless/package.nix` is still doing:

```sh
cd ../git-branchless-*-vendor/esl01-indexedlog-*/
```

but the current vendored layout is under:

```sh
../git-branchless-*-vendor/source-registry-0/esl01-indexedlog-*/
```

Locally, changing only that path lets the build get through `patchPhase` and into compilation.

So this looks like the original downstream Rust 1.89 workaround is now targeting an outdated vendor directory layout, rather than the original upstream `esl01-indexedlog` issue itself.
