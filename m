From: "Samasaur1" <Samasaur1@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/13] swiftPackages.*: build with the default LLVM version
Date: Tue, 02 Sep 2025 05:54:09 +0000
Message-ID: <439408.rc2314982063@nixpkgs.nixlore.dev>
In-Reply-To: <439408.rc2314950061@nixpkgs.nixlore.dev>
References: <439408@nixpkgs.nixlore.dev> <439408.rc2314950061@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/439408#discussion_r2314982063
X-GitHub-Login: Samasaur1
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

Mostly I say this because (assuming I am understanding this correctly) `stdenv` will change but `swiftPackages.stdenv` will still eval, while `swiftPackages.clang` and `swiftPackages.bintools` are totally gone. But it sounds like nothing _should_ have been using them, so I'm happy.
