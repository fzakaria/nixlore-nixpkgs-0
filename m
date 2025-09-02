From: "emilazy" <emilazy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/13] swiftPackages.*: build with the default LLVM version
Date: Tue, 02 Sep 2025 05:48:57 +0000
Message-ID: <439408.rc2314974772@nixpkgs.nixlore.dev>
In-Reply-To: <439408.rc2314950061@nixpkgs.nixlore.dev>
References: <439408@nixpkgs.nixlore.dev> <439408.rc2314950061@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/439408#discussion_r2314974772
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/swift/default.nix b/pkgs/development/compilers/swift/default.nix
> @@ -1,43 +1,21 @@
> [...]
> -    #
> -    # The following selects the correct Clang version, matching the version
> -    # used in Swift.
> -    inherit (swiftLlvmPackages) clang;
> -
> -    # Overrides that create a useful environment for swift packages, allowing
> -    # packaging with `swiftPackages.callPackage`.
> -    inherit (clang) bintools;

Frankly the default `stdenv` change is breaking too, but I just didn’t feel like replacing all the occurrences throughout the tree. These other overrides are for `swiftPackages.callPackage`, and the default `clang` and `bintools` will be used instead in that case.
