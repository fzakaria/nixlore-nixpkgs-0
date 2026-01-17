From: "Alex James" <git@alextjam.es>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?[PATCH_1/1]_fakeroot:_1.37.1.2_=E2=86=92_1.37.2?=
Date: Sat, 17 Jan 2026 22:05:26 +0000
Message-ID: <481154.patch.ce9e494fcadb@nixpkgs.nixlore.dev>
In-Reply-To: <481154@nixpkgs.nixlore.dev>
References: <481154@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/481154/commits/ce9e494fcadb640fe08bc8d213e5185c624b4d71
X-GitHub-Login: al3xtjames
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The Alpine & macOS patches are included in this release.
---
 pkgs/by-name/fa/fakeroot/package.nix | 28 +++++-----------------------
 1 file changed, 5 insertions(+), 23 deletions(-)

diff --git a/pkgs/by-name/fa/fakeroot/package.nix b/pkgs/by-name/fa/fakeroot/package.nix
index ae9883af71f1..3b42386c05d0 100644
--- a/pkgs/by-name/fa/fakeroot/package.nix
+++ b/pkgs/by-name/fa/fakeroot/package.nix
@@ -14,7 +14,7 @@
 }:
 
 stdenv.mkDerivation (finalAttrs: {
-  version = "1.37.1.2";
+  version = "1.37.2";
   pname = "fakeroot";
 
   src = fetchFromGitLab {
@@ -22,30 +22,12 @@ stdenv.mkDerivation (finalAttrs: {
     repo = "fakeroot";
     rev = "upstream/${finalAttrs.version}";
     domain = "salsa.debian.org";
-    hash = "sha256-2ihdvYRnv2wpZrEikP4hCdshY8Eqarqnw3s9HPb+xKU=";
+    hash = "sha256-TU/9oltd+2wYums8EEDUhaIVzwPeQvW13laCrJqb5A4=";
   };
 
-  patches =
-    lib.optionals stdenv.hostPlatform.isLinux [
-      ./einval.patch
-
-      # patches needed for musl libc, borrowed from alpine packaging.
-      # it is applied regardless of the environment to prevent patchrot
-      (fetchpatch {
-        name = "fakeroot-no64.patch";
-        url = "https://git.alpinelinux.org/aports/plain/main/fakeroot/fakeroot-no64.patch?id=f68c541324ad07cc5b7f5228501b5f2ce4b36158";
-        sha256 = "sha256-NCDaB4nK71gvz8iQxlfaQTazsG0SBUQ/RAnN+FqwKkY=";
-      })
-    ]
-    ++ lib.optionals stdenv.hostPlatform.isDarwin [
-      # patch needed to fix execution on macos
-      # TODO: remove when the next release comes out: https://salsa.debian.org/clint/fakeroot/-/merge_requests/34
-      (fetchpatch {
-        name = "fakeroot-fix-macos.patch";
-        url = "https://salsa.debian.org/clint/fakeroot/-/merge_requests/34.diff";
-        hash = "sha256-D5f1bXUaN2YMD/NTx/WIrqDBx/qNHpfLRcPhbdHYLl8=";
-      })
-    ];
+  patches = lib.optionals stdenv.hostPlatform.isLinux [
+    ./einval.patch
+  ];
 
   nativeBuildInputs = [
     autoreconfHook
