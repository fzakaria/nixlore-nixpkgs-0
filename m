From: "booxter" <booxter@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 000/100] swift: 5.10.1 -> 6.2.4
Date: Tue, 01 Sep 2026 01:25:00 +0000
Message-ID: <557896.rc3899911769@nixpkgs.nixlore.dev>
In-Reply-To: <557896.patch.aadf094af612@nixpkgs.nixlore.dev>
References: <557896@nixpkgs.nixlore.dev> <557896.patch.aadf094af612@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/557896#discussion_r3899911769
X-GitHub-Login: booxter
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/swift/by-name/sw/swift/package.nix b/pkgs/development/compilers/swift/by-name/sw/swift/package.nix
> @@ -0,0 +1,244 @@
> [...]
> +    inherit swiftc swift-driver;
> +    tests = lib.packagesFromDirectoryRecursive {
> +      inherit callPackage;
> +      directory = ./tests;
> +    };
> +
> +    # Swift libraries are installed in `lib` to make it easier to use Nixpkgs tooling with them.
> +    swiftLibSubDir = "lib";

There's some inconsistency in casing (`Dir` vs `dir`). Also, in the old 5.x package set, it used lower case, so if the goal here is to stay compatible, then there's a bug.
