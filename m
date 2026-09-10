From: "reckenrode" <reckenrode@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 000/100] swift: 5.10.1 -> 6.2.4
Date: Thu, 10 Sep 2026 00:38:05 +0000
Message-ID: <557896.rc3974366993@nixpkgs.nixlore.dev>
In-Reply-To: <557896.rc3964446880@nixpkgs.nixlore.dev>
References: <557896@nixpkgs.nixlore.dev> <557896.rc3964446880@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/557896#discussion_r3974366993
X-GitHub-Login: reckenrode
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

Ah! It should be `stdlib`, but it works accidentally because of the hook in `swift` to replace rpath references to the toolchain with references to the stdlib, which means the patch is totally unnecessary.

I’ve added a test to SwiftPM to confirm backdeployments don’t pull the toolchain into the closure (even without this patch).
