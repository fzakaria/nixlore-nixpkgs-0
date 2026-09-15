From: "Samasaur1" <Samasaur1@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 000/100] swift: 5.10.1 -> 6.2.4
Date: Tue, 15 Sep 2026 08:36:53 +0000
Message-ID: <557896.rc4013644630@nixpkgs.nixlore.dev>
In-Reply-To: <557896.patch.aadf094af612@nixpkgs.nixlore.dev>
References: <557896@nixpkgs.nixlore.dev> <557896.patch.aadf094af612@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/557896#discussion_r4013644630
X-GitHub-Login: Samasaur1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/swift/by-name/sw/swift/package.nix b/pkgs/development/compilers/swift/by-name/sw/swift/package.nix
> @@ -0,0 +1,257 @@
> [...]
> +
> +    # Swift has a separate resource root from Clang, but locates the Clang resource root via subdir or symlink.
> +    #
> +    # NOTE: We don’t symlink directly here, because that’d add a run-time dep on the full Clang compiler to every
> +    # Swift executable. We instead symlink compiler-rt and copy the headers from Clang to keep the closure size down.
> +    mkdir -p "$out/lib/swift/clang"
> +    ln -s ${lib.escapeShellArg (lib.getBin llvmPackages.compiler-rt)}/{lib,share} "$out/lib/swift/clang/"
> +    cp -rH ${lib.escapeShellArg (lib.getBin llvmPackages.clang)}/resource-root/include/ "$out/lib/swift/clang/"

Just to make sure I'm understanding right: we can use upstream Clang in `$out/bin` because the binary boundary means it just needs to be able to be invoked and produce output files, while the headers going into `$out/lib` need to match up their LLVM internals with the version of LLVM that Swift uses?
