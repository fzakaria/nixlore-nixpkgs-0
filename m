From: "reckenrode" <reckenrode@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 000/100] swift: 5.10.1 -> 6.2.4
Date: Fri, 04 Sep 2026 11:38:39 +0000
Message-ID: <557896.rc3933609196@nixpkgs.nixlore.dev>
In-Reply-To: <557896.rc3930156185@nixpkgs.nixlore.dev>
References: <557896@nixpkgs.nixlore.dev> <557896.rc3930156185@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/557896#discussion_r3933609196
X-GitHub-Login: reckenrode
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/swift/by-name/ll/llvmPackages/package.nix b/pkgs/development/compilers/swift/by-name/ll/llvmPackages/package.nix
> @@ -0,0 +1,154 @@
> [...]
> +            patches = (old.patches or [ ]) ++ [
> +              # The LLDB build on Linux assumes the rpath is set relative to the toolchain and that `SWIFT_LIBRARY_DIR`
> +              # consists of only one path (and is not a list). It needs to point to the stdlib.
> +              ./patches/lldb/0001-Set-stdlib-path-on-Linux.patch
> +              # Otherwise, linking `lldb-server` fails with a missing symbol error on Linux.
> +              ./patches/lldb/0002-Link-lldb-server-to-swiftCore.patch
> +              # Don’t resolve the liblldb symlink to help it find the Swift toolchain that it’s linked into.
> +              ./patches/lldb/0003-Don-t-follow-symlinks-when-finding-liblldb.patch

It’s not even failing for me on macOS 27. It just outright crashes. I need to debug more. It _was_ working. LLDB was such a pain to get working ….
