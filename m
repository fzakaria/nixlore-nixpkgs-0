From: "reckenrode" <reckenrode@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 000/100] swift: 5.10.1 -> 6.2.4
Date: Wed, 09 Sep 2026 02:08:49 +0000
Message-ID: <557896.rc3964003990@nixpkgs.nixlore.dev>
In-Reply-To: <557896.rc3963072944@nixpkgs.nixlore.dev>
References: <557896@nixpkgs.nixlore.dev> <557896.rc3963072944@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/557896#discussion_r3964003990
X-GitHub-Login: reckenrode
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/swift/by-name/sw/swift/package.nix b/pkgs/development/compilers/swift/by-name/sw/swift/package.nix
> @@ -0,0 +1,252 @@
> [...]
> +    ln -s ${lib.escapeShellArg (lib.getExe' llvmPackages_upstream.clang "clang")} "$out/bin/clang"
> +
> +    # Swift has a separate resource root from Clang, but locates the Clang resource root via subdir or symlink.
> +    #
> +    # NOTE: We don’t symlink directly here, because that’d add a run-time dep on the full Clang compiler to every
> +    # Swift executable. We instead symlink compiler-rt and copy the headers from Clang to keep the closure size down.
> +    mkdir -p "$out/lib/swift/clang"
> +    ln -s ${lib.escapeShellArg (lib.getBin llvmPackages.compiler-rt)}/resource-root/{lib,share} "$out/lib/swift/clang/"

I added a manual invocation of `noBrokenSymlinksInAllOutputs`, which should have caught this error. (I also fixed it.)
