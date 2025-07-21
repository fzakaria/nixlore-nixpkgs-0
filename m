From: "fumnanya" <fmowete@outlook.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] fakeroot: add patch to fix on macos
Date: Mon, 21 Jul 2025 00:12:09 +0000
Message-ID: <427036.patch.0228250f6fac@nixpkgs.nixlore.dev>
In-Reply-To: <427036@nixpkgs.nixlore.dev>
References: <427036@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/427036/commits/0228250f6facd75b7281790c60be49e81153307a
X-GitHub-Login: dibenzepin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/fa/fakeroot/package.nix | 30 ++++++++++++++++++----------
 1 file changed, 20 insertions(+), 10 deletions(-)

diff --git a/pkgs/by-name/fa/fakeroot/package.nix b/pkgs/by-name/fa/fakeroot/package.nix
index a7fbca8e3305..ae9883af71f1 100644
--- a/pkgs/by-name/fa/fakeroot/package.nix
+++ b/pkgs/by-name/fa/fakeroot/package.nix
@@ -25,17 +25,27 @@ stdenv.mkDerivation (finalAttrs: {
     hash = "sha256-2ihdvYRnv2wpZrEikP4hCdshY8Eqarqnw3s9HPb+xKU=";
   };
 
-  patches = lib.optionals stdenv.hostPlatform.isLinux [
-    ./einval.patch
+  patches =
+    lib.optionals stdenv.hostPlatform.isLinux [
+      ./einval.patch
 
-    # patches needed for musl libc, borrowed from alpine packaging.
-    # it is applied regardless of the environment to prevent patchrot
-    (fetchpatch {
-      name = "fakeroot-no64.patch";
-      url = "https://git.alpinelinux.org/aports/plain/main/fakeroot/fakeroot-no64.patch?id=f68c541324ad07cc5b7f5228501b5f2ce4b36158";
-      sha256 = "sha256-NCDaB4nK71gvz8iQxlfaQTazsG0SBUQ/RAnN+FqwKkY=";
-    })
-  ];
+      # patches needed for musl libc, borrowed from alpine packaging.
+      # it is applied regardless of the environment to prevent patchrot
+      (fetchpatch {
+        name = "fakeroot-no64.patch";
+        url = "https://git.alpinelinux.org/aports/plain/main/fakeroot/fakeroot-no64.patch?id=f68c541324ad07cc5b7f5228501b5f2ce4b36158";
+        sha256 = "sha256-NCDaB4nK71gvz8iQxlfaQTazsG0SBUQ/RAnN+FqwKkY=";
+      })
+    ]
+    ++ lib.optionals stdenv.hostPlatform.isDarwin [
+      # patch needed to fix execution on macos
+      # TODO: remove when the next release comes out: https://salsa.debian.org/clint/fakeroot/-/merge_requests/34
+      (fetchpatch {
+        name = "fakeroot-fix-macos.patch";
+        url = "https://salsa.debian.org/clint/fakeroot/-/merge_requests/34.diff";
+        hash = "sha256-D5f1bXUaN2YMD/NTx/WIrqDBx/qNHpfLRcPhbdHYLl8=";
+      })
+    ];
 
   nativeBuildInputs = [
     autoreconfHook
