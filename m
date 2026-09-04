From: "reckenrode" <reckenrode@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 000/100] swift: 5.10.1 -> 6.2.4
Date: Fri, 04 Sep 2026 11:37:59 +0000
Message-ID: <557896.rc3933605152@nixpkgs.nixlore.dev>
In-Reply-To: <557896.rc3930612023@nixpkgs.nixlore.dev>
References: <557896@nixpkgs.nixlore.dev> <557896.rc3930612023@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/557896#discussion_r3933605152
X-GitHub-Login: reckenrode
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/swift/by-name/sw/swiftc/package.nix b/pkgs/development/compilers/swift/by-name/sw/swiftc/package.nix
> @@ -0,0 +1,586 @@
> [...]
> +    # Swift has a separate resource root from Clang, but locates the Clang
> +    # resource root via subdir or symlink.
> +    #
> +    # NOTE: We don't symlink directly here, because that'd add a run-time dep
> +    # on the full Clang compiler to every Swift executable. The copy here is
> +    # just copying the 3 symlinks inside to smaller closures.
> +    mkdir -p "''${!outputLib}/lib/swift/clang"
> +    cp -P ${lib.escapeShellArg (lib.getBin clang)}/resource-root/* "''${!outputLib}/lib/swift/clang/"

I’m moving this to `swift` since they’re target-dependent. My plan for cross-compilation is to make `swift` vary based on the target while keeping `swiftc` multitarget (and thus reusable), so this supports that.

I symlink from compiler-rt directly and copy the headers for closure-size reduction.
