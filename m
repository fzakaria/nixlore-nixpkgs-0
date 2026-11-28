From: "Aleksi Hannula" <ahannula4+nixgit@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/8] minimal-bootstrap.{glibc,musl-static}: fix path to libgcc
Date: Sat, 28 Nov 2026 08:30:01 +0000
Message-ID: <594495.patch.4f3800f5b812@nixpkgs.nixlore.dev>
In-Reply-To: <594495@nixpkgs.nixlore.dev>
References: <594495@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/594495/commits/4f3800f5b812016b0acc712104abbc3cbfeb02c9
X-GitHub-Login: Gskartwii
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Now that gcc is split into multiple packages, we no longer need to add
${gcc}/lib into the path. In fact, that path no longer exists.

In cleaning this up, I noticed that ${libgcc}/lib was erroneously being
used for RUNPATH. To my knowledge, linkers don't search the gcc
version-specific directory structure from RUNPATH entries, so now we
point directly at the directory that actually contains the library.

Also to my knowledge, it's unnecessary to specify both -B and -L on the
same path, since -B adds the libraries to the same path as -L (among
other search paths that are not touched by -L).
---
 pkgs/os-specific/linux/minimal-bootstrap/glibc/default.nix | 5 +++--
 pkgs/os-specific/linux/minimal-bootstrap/musl/static.nix   | 3 ++-
 2 files changed, 5 insertions(+), 3 deletions(-)

diff --git a/pkgs/os-specific/linux/minimal-bootstrap/glibc/default.nix b/pkgs/os-specific/linux/minimal-bootstrap/glibc/default.nix
index 3bdb9104c5e7..8722f353726f 100644
--- a/pkgs/os-specific/linux/minimal-bootstrap/glibc/default.nix
+++ b/pkgs/os-specific/linux/minimal-bootstrap/glibc/default.nix
@@ -72,9 +72,10 @@ bash.runCommand "${pname}-${version}"
     mkdir build
     cd build
     # libstdc++.so is built against musl and fails to link
+    LIBGCC_PATH="${libgcc}/lib/gcc/${hostPlatform.config}/${libgcc.version}"
     export CXX=false
-    export CFLAGS="-B${libgcc}/lib -L${libgcc}/lib -Wl,-rpath,${gcc}/lib,-rpath,${libgcc} -O1 -Wno-error=attribute-alias -Wno-error=maybe-uninitialized -fexceptions"
-    export LDFLAGS="-L${libgcc}/lib -L${libgcc}/lib/gcc/${hostPlatform.config}/${libgcc.version} -B${libgcc}/lib -B${libgcc}/lib/gcc/${hostPlatform.config}/${libgcc.version}"
+    export CFLAGS="-B$LIBGCC_PATH -Wl,-rpath,$LIBGCC_PATH -O1 -Wno-error=attribute-alias -Wno-error=maybe-uninitialized -fexceptions"
+    export LDFLAGS="-B$LIBGCC_PATH"
     bash ../configure \
       --prefix=$out \
       --build=${buildPlatform.config} \
diff --git a/pkgs/os-specific/linux/minimal-bootstrap/musl/static.nix b/pkgs/os-specific/linux/minimal-bootstrap/musl/static.nix
index 27bfc63aa75f..87d91ffde3ed 100644
--- a/pkgs/os-specific/linux/minimal-bootstrap/musl/static.nix
+++ b/pkgs/os-specific/linux/minimal-bootstrap/musl/static.nix
@@ -82,7 +82,8 @@ bash.runCommand "${pname}-${version}"
       src/misc/wordexp.c
 
     # Configure
-    export CC="${binutilsTargetPrefix}gcc -B${libgcc}/lib/gcc/${hostPlatform.config}/${libgcc.version} -Wl,-rpath,${libgcc}/lib/gcc/${hostPlatform.config}/${libgcc.version}"
+    LIBGCC_PATH=${libgcc}/lib/gcc/${hostPlatform.config}/${libgcc.version}
+    export CC="${binutilsTargetPrefix}gcc -B$LIBGCC_PATH -Wl,-rpath,$LIBGCC_PATH"
     bash ./configure \
       --prefix=$out \
       --build=${buildPlatform.config} \
