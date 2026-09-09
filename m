From: "reckenrode" <reckenrode@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 000/100] swift: 5.10.1 -> 6.2.4
Date: Wed, 09 Sep 2026 02:09:20 +0000
Message-ID: <557896.rc3964007001@nixpkgs.nixlore.dev>
In-Reply-To: <557896.rc3963464979@nixpkgs.nixlore.dev>
References: <557896@nixpkgs.nixlore.dev> <557896.rc3963464979@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/557896#discussion_r3964007001
X-GitHub-Login: reckenrode
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/swift/by-name/sw/swift/package.nix b/pkgs/development/compilers/swift/by-name/sw/swift/package.nix
> @@ -0,0 +1,253 @@
> [...]
> +    cp -r ${lib.escapeShellArg docLinks}/* "$doc"
> +    cp -r ${lib.escapeShellArg manLinks}/* "$man"
> +
> +    # Make writable temporarily to allow for the fixups below to be made to the outputs.
> +    chmod -R u+w "$out/bin" "$out/lib" "$out/nix-support"
> +
> +    # Swift expects to find Clang next to it.
> +    ln -s ${lib.escapeShellArg (lib.getExe' llvmPackages_upstream.clang "clang")} "$out/bin/clang"

I was wondering whether I needed to include `clang++` in the toolchain. I’ve changed the C++ interop test to rely on Swift to invoke `clang++`, so it should fail when it’s not available. I’m waiting on Linux to finish bootstrapping to confirm.
