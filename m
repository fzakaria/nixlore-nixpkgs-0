From: "siraben" <siraben@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] minimal-bootstrap: Refactor for gcc-ng
Date: Sat, 26 Sep 2026 03:00:53 +0000
Message-ID: <532618.c5842590815@nixpkgs.nixlore.dev>
In-Reply-To: <532618@nixpkgs.nixlore.dev>
References: <532618@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/532618#issuecomment-5842590815
X-GitHub-Login: siraben
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

We should restore `-O1` because the explicit bootstrap compiler optimization setting was dropped by this PR.

x86_64-linux, using fresh source-prefetched stores, no substitutes, 2 jobs on 4 cores:

| | Time |
|---|---|
| Base (mean of 3) | 50m17s |
| This PR (mean of 3) | 55m46s |
| adding patch back (mean of 3) | **47m13s** |


```diff
--- a/pkgs/os-specific/linux/minimal-bootstrap/gcc/ng.nix
+++ b/pkgs/os-specific/linux/minimal-bootstrap/gcc/ng.nix
@@ -102,6 +102,9 @@
       # Our custom hook; see common.nix.
       export gccng_skip_target_lib_config=y

+      export CFLAGS="-O1"
+      export CXXFLAGS="-O1"
       export LDFLAGS="-Wl,-rpath,${libmpc}/lib,-rpath,${libmpfr}/lib,-rpath,${libgmp}/lib,-rpath-link,${libc}/lib"
       bash ${common.monorepoSrc}/configure \
         --prefix=$out \
--- a/pkgs/os-specific/linux/minimal-bootstrap/glibc/default.nix
+++ b/pkgs/os-specific/linux/minimal-bootstrap/glibc/default.nix
@@ -73,7 +73,7 @@
     cd build
     # libstdc++.so is built against musl and fails to link
     export CXX=false
-    export CFLAGS="-B${libgcc}/lib -L${libgcc}/lib -Wl,-rpath,${gcc}/lib,-rpath,${libgcc} -O2 -Wno-error=attribute-alias -Wno-error=maybe-uninitialized -fexceptions"
+    export CFLAGS="-B${libgcc}/lib -L${libgcc}/lib -Wl,-rpath,${gcc}/lib,-rpath,${libgcc} -O1 -Wno-error=attribute-alias -Wno-error=maybe-uninitialized -fexceptions"
     export LDFLAGS="-L${libgcc}/lib -L${libgcc}/lib/gcc/${hostPlatform.config}/${libgcc.version} -B${libgcc}/lib -B${libgcc}/lib/gcc/${hostPlatform.config}/${libgcc.version}"
     bash ../configure \
       --prefix=$out \
```
