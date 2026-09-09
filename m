From: "booxter" <booxter@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 000/100] swift: 5.10.1 -> 6.2.4
Date: Wed, 09 Sep 2026 03:46:41 +0000
Message-ID: <557896.rc3964446880@nixpkgs.nixlore.dev>
In-Reply-To: <557896.r5149498004@nixpkgs.nixlore.dev>
References: <557896@nixpkgs.nixlore.dev> <557896.r5149498004@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/557896#discussion_r3964446880
X-GitHub-Login: booxter
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/swift/by-name/sw/swiftpm/patches/0004-fix-backdeploy-rpath.patch b/pkgs/development/compilers/swift/by-name/sw/swiftpm/patches/0004-fix-backdeploy-rpath.patch
> @@ -0,0 +1,56 @@
> [...]
> +                     // When deploying to macOS prior to macOS 12, add an rpath to the
> +                     // back-deployed concurrency libraries.
> +-                    let backDeployedStdlib = try buildParameters.toolchain.macosSwiftStdlib
> +-                        .parentDirectory
> +-                        .parentDirectory
> ++                    let backDeployedStdlib = try AbsolutePath(validating: "@swift-lib@")
> ++                        .appending("lib")
> +                         .appending("swift-5.5")

I don't grasp what this patch is for, but it looks like maybe it's passing a non-existing path? `@swift-lib@` here is `swift.out`, and I only see this:

```
./result/lib/swift-6.2
./result/lib/swift-6.2/macosx
./result/lib/swift-6.2/macosx/libswiftCompatibilitySpan.dylib
```
