From: "emilazy" <emilazy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rustc: fix pkgsLLVM
Date: Thu, 21 Aug 2025 11:09:03 +0000
Message-ID: <429745.c3210080241@nixpkgs.nixlore.dev>
In-Reply-To: <429745@nixpkgs.nixlore.dev>
References: <429745@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/429745#issuecomment-3210080241
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

We add `llvmPackages.libunwind` to `buildInputs` depending on `stdenv.targetPlatform.isLLVM`. The `libgcc_s` hack aside, I don’t see how that can be correct – it should surely be either `stdenv.hostPlatform.isLLVM` or be a `libunwind` for the *target* platform.

Other than that, it seems like this is likely downstream of either or both of issues wiring up `llvmPackages`, and the Rust derivation’s confusion about cross. `pkgsLLVM.buildPackages.hostPackages` doesn’t exist, but assuming we’re talking about `targetPackages` instead, perhaps these lines are the culprit?

```nix
      ccForBuild = ccPrefixForStdenv pkgsBuildBuild.targetPackages.stdenv;
      cxxForBuild = cxxPrefixForStdenv pkgsBuildBuild.targetPackages.stdenv;
      ccForHost = ccPrefixForStdenv pkgsBuildHost.targetPackages.stdenv;
      cxxForHost = cxxPrefixForStdenv pkgsBuildHost.targetPackages.stdenv;
      ccForTarget = ccPrefixForStdenv pkgsBuildTarget.targetPackages.stdenv;
      cxxForTarget = cxxPrefixForStdenv pkgsBuildTarget.targetPackages.stdenv;
```
