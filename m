From: "booxter" <booxter@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/82] swift: 6.3.3 -> 6.4.0
Date: Mon, 19 Oct 2026 22:55:34 +0000
Message-ID: <574002.rc4319696363@nixpkgs.nixlore.dev>
In-Reply-To: <574002.patch.b38407baee18@nixpkgs.nixlore.dev>
References: <574002@nixpkgs.nixlore.dev> <574002.patch.b38407baee18@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/574002#discussion_r4319696363
X-GitHub-Login: booxter
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/swift/by-name/sw/swift-build/package.nix b/pkgs/development/compilers/swift/by-name/sw/swift-build/package.nix
> @@ -29,6 +32,23 @@
> [...]
> +
> +  swift' = swift.override {
> +    enableRepl = false;
> +    enableSourceKitLSP = false;
> +  };
> +
> +  # FIXME: Drop once `darwin.sigtool` has a new release.
> +  sigtool = darwin.sigtool.overrideAttrs (old: {

This broke `swiftpm.tests.swift-testing` as follows:

```
[52 / 63] SmokeTests-product
[59 / 63] SmokeTests-product
codesign: error: Failed to spawn codesign_allocate: No such file or directory
error: CodeSign /nix/var/nix/builds/nix-80098-3788774818/src/.build/out/Products/Debu
g/SmokeTests.xctest failed with a nonzero exit code. Command line:     cd /nix/var/ni
x/builds/nix-80098-3788774818/src
    
    Signing Identity:     "-"
    
    /nix/store/7z3ks5ycydhw48n3gknbg312d20aiyhy-sigtool-0.2.2-unstable-2026-10-14/bin
/codesign --force --sign - --entitlements /nix/var/nix/builds/nix-80098-3788774818/sr
c/.build/out/Intermediates.noindex/SwiftTestingSmokeTest.build/Debug/SmokeTests-p.bui
ld/SmokeTests.xctest.xcent --timestamp\=none --generate-entitlement-der /nix/var/nix/
builds/nix-80098-3788774818/src/.build/out/Products/Debug/SmokeTests.xctest
error: Build failed
error: fatalError
```

Because apparently the fork needs `cctools` wrapped and nixpkgs `sigtool` package erroneously missed it.
