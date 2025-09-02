From: "emilazy" <emilazy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/13] swiftPackages.*: build with the default LLVM version
Date: Tue, 02 Sep 2025 05:48:12 +0000
Message-ID: <439408.rc2314973759@nixpkgs.nixlore.dev>
In-Reply-To: <439408.rc2314920241@nixpkgs.nixlore.dev>
References: <439408@nixpkgs.nixlore.dev> <439408.rc2314920241@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/439408#discussion_r2314973759
X-GitHub-Login: emilazy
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

It’d need some tweaking to the wording now that `include` isn’t also a symlink, and the whole derivation is getting rewritten by Randy anyway. Not sure it’s worth it. This stuff shouldn’t be in `$lib` and getting pulled in as a runtime dependency of Swift applications at all, anyway…
