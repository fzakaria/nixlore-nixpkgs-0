From: "alyssais" <alyssais@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] meson: 1.10.2 -> 1.12.0, modernize
Date: Mon, 03 Aug 2026 13:14:12 +0000
Message-ID: <548621.rc3704165411@nixpkgs.nixlore.dev>
In-Reply-To: <548621.patch.9bdf09b40d0f@nixpkgs.nixlore.dev>
References: <548621@nixpkgs.nixlore.dev> <548621.patch.9bdf09b40d0f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/548621#discussion_r3704165411
X-GitHub-Login: alyssais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/me/meson/package.nix b/pkgs/by-name/me/meson/package.nix
> @@ -114,26 +189,51 @@ python3.pkgs.buildPythonApplication rec {
> [...]
>      ++ (map (f: ''rm -vr "${f}";'') (
>        [
> +        # Nixpkgs cctools does not have bitcode support.
> +        "test cases/osx/7 bitcode"
> +        # Fails because "_FORTIFY_SOURCE requires compiling with optimization (-O)"
> +        "test cases/common/282 -D_FORTIFY_SOURCE=2 and -O0"
> +        # requires static zlib, see #66461
> +        "test cases/linuxlike/14 static dynamic linkage"

This is what's blocked us from upgrading so far, see https://github.com/NixOS/nixpkgs/pull/505000.  I don't think it's right to just skip these tests; I think they're telling us something.
