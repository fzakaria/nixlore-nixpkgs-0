From: "sempiternal-aurora" <sempiternal-aurora@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] multiple-outputs.sh: Fix propagatedBuildOutputs and structuredAttrs
Date: Sat, 05 Sep 2026 05:34:31 +0000
Message-ID: <553979.c5549704262@nixpkgs.nixlore.dev>
In-Reply-To: <553979@nixpkgs.nixlore.dev>
References: <553979@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/553979#issuecomment-5549704262
X-GitHub-Login: sempiternal-aurora
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Would the regression test demonstrate this is correct without waiting for either of those packages to build? Seems to me like we should add the test and just merge it, and let those dependencies be fixed later.

Main thing is I just don't have a hard regression test right now. For testing, I've done a few things:

The one big test is `tzdata`, which has `__structuredAttrs = true` and `propagatedBuildOutputs = [ ];`. On master, this isn't properly respected, and building `tzdata.dev` you find a `nix-support/propagated-build-inputs` file containing the `bin` and `out` outputs. This should not exist, and on the tip of this branch on `aarch64-linux` and `aarch64-darwin` it doesn't anymore, which is the expected behaviour of `propagatedBuildOutputs`. `gnucobol` is just included as a test as without `propagatedBuildOutputs` being respected, a dependency cycle occurs between the `dev` and `bin` outputs, so the build fails.

In the other direction, I just built `pkgs.awstats` on `aarch64-linux` and `aarch64-darwin`. It doesn't have `__structuredAttrs` set, but does have `propagatedBuildOutputs` set, and it also gives a dependency cycle so will fail to build if this isn't respected. On the tip of this branch, it builds on both `aarch64-linux` and `aarch64-darwin`

Furthermore, most of the stdenv now has `__structuredAttrs` enable, and no `propagatedBuildOutputs`, and still builds under this change.

This makes me confident that the changes won't cause any regressions. Without `__structuredAttrs` things continue to work, with `__structuredAttrs` it now properly respects `propagatedBuildOutputs` if it exists, and has the same behaviour as before if not.
