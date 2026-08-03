From: "mdaniels5757" <mdaniels5757@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] meson: 1.10.2 -> 1.12.0, modernize
Date: Mon, 03 Aug 2026 21:51:18 +0000
Message-ID: <548621.rc3707927664@nixpkgs.nixlore.dev>
In-Reply-To: <548621.rc3704165411@nixpkgs.nixlore.dev>
References: <548621@nixpkgs.nixlore.dev> <548621.rc3704165411@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/548621#discussion_r3707927664
X-GitHub-Login: mdaniels5757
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

What do you think that this test is telling us? (I assume you meant to comment on only the fortify test -- the zlib one is pre-existing.) 

Looking at the commit that added the test and the linked bug, I don't get the impression that this is related to anything new: https://github.com/mesonbuild/meson/commit/31ba0a75125808c10d58c93b713f42890822f3cf.

Looking at https://github.com/NixOS/nixpkgs/blob/d6484a43deb68e4ed411bd277ab56e09e9948a72/pkgs/build-support/cc-wrapper/add-hardening.sh#L96-L98, and at #246244, I think the intent seems to be that build systems shouldn't be able to override _FORTIFY_SOURCE without Nixpkgs's permission (`hardeningDisable = [ "fortify" ];`).

We could grant that permission, but that seems imprudent (given that it's just for this test). Or we could re-evaluate the decision to force the fortify flag. But I don't think I see a meson-specific problem here? What am I missing?
