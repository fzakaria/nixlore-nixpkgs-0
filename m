From: "LucasTavaresA" <LucasTavaresA@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] makeBinaryWrapper: reject prefix/suffix with an empty path segment
Date: Sun, 04 Oct 2026 17:46:11 +0000
Message-ID: <548442.c5982718951@nixpkgs.nixlore.dev>
In-Reply-To: <548442@nixpkgs.nixlore.dev>
References: <548442@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/548442#issuecomment-5982718951
X-GitHub-Login: LucasTavaresA
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It breaks `lisp-with-packages` on `nixos-unstable` c59305bab

>error: Cannot build '/nix/store/mn2aj265yypngdxsiind79njahrl3nwx-sbcl-with-packages.drv'.
       Reason: builder failed with exit code 1.
       Last 11 log lines:
       > Running phase: installPhase
       > mkdir: created directory '/nix/store/ywlqigdm9pbsyc7s0qdwa6cp5jpppslr-sbcl-with-packages'
       > mkdir: created directory '/nix/store/ywlqigdm9pbsyc7s0qdwa6cp5jpppslr-sbcl-with-packages/bin'
       > <stdin>: In function 'main':
       > <stdin>:62:6: error: #error --prefix CL_SOURCE_REGISTRY would introduce an empty PATH-like segment (empty, or a leading/trailing/doubled `:`). This is interpreted as "search the current directory" by shells, execvp() and the dynamic linker, see https:
       > <stdin>:64:6: error: #error --prefix ASDF_OUTPUT_TRANSLATIONS would introduce an empty PATH-like segment (empty, or a leading/trailing/doubled `:`). This is interpreted as "search the current directory" by shells, execvp() and the dynamic linker, see https:

claude opus 5.5 fixed it with
```patch
--- a/pkgs/by-name/ma/makeBinaryWrapper/make-binary-wrapper.sh
+++ b/pkgs/by-name/ma/makeBinaryWrapper/make-binary-wrapper.sh
@@ -335,6 +335,9 @@ assertNoEmptySegment() {
         # https://github.com/lua/lua/blob/v5.5.1/loadlib.c#L274
         # https://github.com/lua/lua/blob/v5.5.1/loadlib.c#L475
         LUA_PATH|LUA_CPATH|LUA_PATH_*|LUA_CPATH_*) return 0 ;;
+        # In ASDF an empty segment uses the user/system configuration and defaults
+        # https://asdf.common-lisp.dev/asdf.html#Shell_002dfriendly-syntax-for-configuration
+        CL_SOURCE_REGISTRY|ASDF_OUTPUT_TRANSLATIONS) return 0 ;;
     esac
```
it could be fixed in `nix-cl` which sets it in line :377

i tested it with `nix-build -E 'with import <nixpkgs> {}; sbcl.withPackages (ps: [ ps.alexandria ])'` and it builds, but im not qualified to assess how good of a change this is.
