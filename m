From: "Samasaur1" <Samasaur1@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/13] swiftPackages.*: build with the default LLVM version
Date: Tue, 02 Sep 2025 05:05:38 +0000
Message-ID: <439408.rc2314920241@nixpkgs.nixlore.dev>
In-Reply-To: <439408.patch.2153141b5127@nixpkgs.nixlore.dev>
References: <439408@nixpkgs.nixlore.dev> <439408.patch.2153141b5127@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/439408#discussion_r2314920241
X-GitHub-Login: Samasaur1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/swift/compiler/default.nix b/pkgs/development/compilers/swift/compiler/default.nix
> @@ -714,14 +733,8 @@ stdenv.mkDerivation {
>      ln -s $lib/lib/swift $out/lib/swift
>  
>      # Swift has a separate resource root from Clang, but locates the Clang
> -    # resource root via subdir or symlink. Provide a default here, but we also
> -    # patch Swift to prefer NIX_CC if set.
> -    #
> -    # NOTE: We don't symlink directly here, because that'd add a run-time dep
> -    # on the full Clang compiler to every Swift executable. The copy here is

might be worth keeping this comment around?
