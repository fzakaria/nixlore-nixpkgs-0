From: "reckenrode" <reckenrode@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 000/100] swift: 5.10.1 -> 6.2.4
Date: Tue, 15 Sep 2026 11:35:54 +0000
Message-ID: <557896.rc4015119784@nixpkgs.nixlore.dev>
In-Reply-To: <557896.rc4013644630@nixpkgs.nixlore.dev>
References: <557896@nixpkgs.nixlore.dev> <557896.rc4013644630@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/557896#discussion_r4015119784
X-GitHub-Login: reckenrode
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

Swift and SwiftPM support upstream Clang when they need to invoke `clang` or `clang++` (e.g., they’ll refrain from passing unsupported options). I assumed we’d want to use upstream Clang in the toolchain instead of Swift’s fork. For `resource-root`, the files presumably need to match the version of the statically linked LLVM and `libclang`.
