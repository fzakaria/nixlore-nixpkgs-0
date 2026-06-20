From: "dramforever" <dramforever@live.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/8] stdenv: Add move-libx32 hook for x32
Date: Sat, 20 Jun 2026 14:27:17 +0000
Message-ID: <533626.patch.b1046442aa9d@nixpkgs.nixlore.dev>
In-Reply-To: <533626@nixpkgs.nixlore.dev>
References: <533626@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/533626/commits/b1046442aa9d63377261e47bfd016e1a42672c5a
X-GitHub-Login: zwang20
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Like lib64 for some 64-bit targets, some packages follow the convention
of installing libraries to libx32 on x32. Add move-libx32 analogous to
move-lib64.

Only enable it on x32 to avoid rebuilds.
---
 pkgs/build-support/setup-hooks/move-libx32.sh | 17 +++++++++++++++++
 pkgs/stdenv/generic/default.nix               |  7 ++++++-
 2 files changed, 23 insertions(+), 1 deletion(-)
 create mode 100644 pkgs/build-support/setup-hooks/move-libx32.sh

diff --git a/pkgs/build-support/setup-hooks/move-libx32.sh b/pkgs/build-support/setup-hooks/move-libx32.sh
new file mode 100644
index 000000000000..09a0c28d2fbe
--- /dev/null
+++ b/pkgs/build-support/setup-hooks/move-libx32.sh
@@ -0,0 +1,17 @@
+# This setup hook is like _moveLib64 but it's for libx32
+
+fixupOutputHooks+=(_moveLibx32)
+
+_moveLibx32() {
+    if [ "${dontMoveLibx32-}" = 1 ]; then return; fi
+    if [ ! -e "$prefix/libx32" -o -L "$prefix/libx32" ]; then return; fi
+    echo "moving $prefix/libx32/* to $prefix/lib"
+    mkdir -p $prefix/lib
+    shopt -s dotglob
+    for i in $prefix/libx32/*; do
+        mv --no-clobber "$i" $prefix/lib
+    done
+    shopt -u dotglob
+    rmdir $prefix/libx32
+    ln -s lib $prefix/libx32
+}
diff --git a/pkgs/stdenv/generic/default.nix b/pkgs/stdenv/generic/default.nix
index 95d9228d7da2..e067093fa245 100644
--- a/pkgs/stdenv/generic/default.nix
+++ b/pkgs/stdenv/generic/default.nix
@@ -105,7 +105,12 @@ let
 
     let
       defaultNativeBuildInputs =
-        extraNativeBuildInputs ++ defaultNativeBuildInputs0 ++ lib.optionals hasCC [ cc ];
+        extraNativeBuildInputs
+        ++ defaultNativeBuildInputs0
+        ++ lib.optionals hostPlatform.isX32 [
+          ../../build-support/setup-hooks/move-libx32.sh
+        ]
+        ++ lib.optionals hasCC [ cc ];
 
       defaultBuildInputs = extraBuildInputs;
 
