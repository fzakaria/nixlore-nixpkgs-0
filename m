From: "David McFarland" <corngood@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 030/100] libidn2: fix no-bootstrap-reference.nix on cygwin
Date: Tue, 30 Sep 2025 16:24:04 +0000
Message-ID: <447520.patch.ec18de14ac85@nixpkgs.nixlore.dev>
In-Reply-To: <447520@nixpkgs.nixlore.dev>
References: <447520@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/447520/commits/ec18de14ac85fae1b1aeb0d6cb8c758937bea86a
X-GitHub-Login: corngood
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../libidn2/no-bootstrap-reference.nix        | 48 +++++++++++--------
 1 file changed, 27 insertions(+), 21 deletions(-)

diff --git a/pkgs/development/libraries/libidn2/no-bootstrap-reference.nix b/pkgs/development/libraries/libidn2/no-bootstrap-reference.nix
index 7c01fddb75bd..c322213522f2 100644
--- a/pkgs/development/libraries/libidn2/no-bootstrap-reference.nix
+++ b/pkgs/development/libraries/libidn2/no-bootstrap-reference.nix
@@ -20,26 +20,32 @@ runCommandLocal "${libidn2.pname}-${libidn2.version}"
     };
     inherit (libidn2) meta;
   }
-  ''
-    cp -r '${libidn2.bin}' "$bin"
-    chmod +w "$bin"/bin/*
-    patchelf \
-      --set-interpreter '${stdenv.cc.bintools.dynamicLinker}' \
-      --set-rpath '${
-        lib.concatMapStringsSep ":" (p: lib.getLib p + "/lib") [
-          stdenv.cc.libc
-          libunistring
-          libidn2
-        ]
-      }' \
-      "$bin"/bin/*
+  (
+    ''
+      cp -r '${libidn2.bin}' "$bin"
+      chmod +w "$bin"/bin/*
+    ''
+    + lib.optionalString stdenv.hostPlatform.isElf ''
+      patchelf \
+        --set-interpreter '${stdenv.cc.bintools.dynamicLinker}' \
+        --set-rpath '${
+          lib.concatMapStringsSep ":" (p: lib.getLib p + "/lib") [
+            stdenv.cc.libc
+            libunistring
+            libidn2
+          ]
+        }' \
+        "$bin"/bin/*
+    ''
+    + ''
 
-    cp -r '${libidn2.dev}' "$dev"
-    chmod +w "$dev"/nix-support/propagated-build-inputs
-    substituteInPlace "$dev"/nix-support/propagated-build-inputs \
-      --replace '${libidn2.bin}' "$bin"
-    substituteInPlace "$dev"/lib/pkgconfig/libidn2.pc \
-      --replace '${libidn2.dev}' "$dev"
+      cp -r '${libidn2.dev}' "$dev"
+      chmod +w "$dev"/nix-support/propagated-build-inputs
+      substituteInPlace "$dev"/nix-support/propagated-build-inputs \
+        --replace '${libidn2.bin}' "$bin"
+      substituteInPlace "$dev"/lib/pkgconfig/libidn2.pc \
+        --replace '${libidn2.dev}' "$dev"
 
-    ln -s '${libidn2.out}' "$out" # it's hard to be without any $out
-  ''
+      ln -s '${libidn2.out}' "$out" # it's hard to be without any $out
+    ''
+  )
