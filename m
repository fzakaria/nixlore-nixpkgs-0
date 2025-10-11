From: "Samasaur1" <Samasaur1@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/24] swiftPackages.*: 5.8 -> 5.10.1
Date: Sat, 11 Oct 2025 21:33:48 +0000
Message-ID: <447292.rc2423141987@nixpkgs.nixlore.dev>
In-Reply-To: <447292.rc2423127179@nixpkgs.nixlore.dev>
References: <447292@nixpkgs.nixlore.dev> <447292.rc2423127179@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/447292#discussion_r2423141987
X-GitHub-Login: Samasaur1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/swift/swiftpm/patches/disable-xctest.patch b/pkgs/development/compilers/swift/swiftpm/patches/disable-xctest.patch
> @@ -3,35 +3,12 @@ command-line runner available, so disable support.
> [...]
> -@@ -134,6 +137,7 @@ do {
> -     exit(1)
> - }
> - 
> -+#endif // nix
> - #else
> - 
> - #if os(Windows)

Tracked it down, it looks like swiftpm-xctest-helper was moved to Xcode and dropped from SwiftPM in 5.9: https://github.com/swiftlang/swift-package-manager/pull/6869
