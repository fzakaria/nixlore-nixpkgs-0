From: "Samasaur1" <Samasaur1@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/24] swiftPackages.*: 5.8 -> 5.10.1
Date: Sat, 11 Oct 2025 21:39:12 +0000
Message-ID: <447292.rc2423144098@nixpkgs.nixlore.dev>
In-Reply-To: <447292.rc2423126466@nixpkgs.nixlore.dev>
References: <447292@nixpkgs.nixlore.dev> <447292.rc2423126466@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/447292#discussion_r2423144098
X-GitHub-Login: Samasaur1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/swift/swiftpm/default.nix b/pkgs/development/compilers/swift/swiftpm/default.nix
> @@ -413,8 +413,8 @@ stdenv.mkDerivation (
>        # swift-corelibs-xctest.
>        swiftpmMakeMutable swift-tools-support-core
>        substituteInPlace .build/checkouts/swift-tools-support-core/Sources/TSCTestSupport/XCTestCasePerf.swift \
> -        --replace 'canImport(Darwin)' 'false'
>        patch -p1 -d .build/checkouts/swift-tools-support-core -i ${swift-tools-support-core-glibc-fix}
> +        --replace-fail 'canImport(Darwin)' 'false'

Whoops, my bad. It is fixed by a later commit because we drop that patch line, but I've fixed it here too
