From: "LilDojd" <yawner@pm.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] mmseqs2: 18-8cc5c -> 20-ae60e
Date: Mon, 23 Nov 2026 21:49:43 +0000
Message-ID: <592288.patch.826e5f53d20b@nixpkgs.nixlore.dev>
In-Reply-To: <592288@nixpkgs.nixlore.dev>
References: <592288@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/592288/commits/826e5f53d20bae011d6d86e7ad56b3dcc62edcbf
X-GitHub-Login: LilDojd
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/mm/mmseqs2/package.nix | 9 +++++++--
 1 file changed, 7 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/mm/mmseqs2/package.nix b/pkgs/by-name/mm/mmseqs2/package.nix
index 0c01238ae534..655fa1ecc1e3 100644
--- a/pkgs/by-name/mm/mmseqs2/package.nix
+++ b/pkgs/by-name/mm/mmseqs2/package.nix
@@ -4,6 +4,8 @@
   stdenv,
   fetchFromGitHub,
   cmake,
+  cargo,
+  rustc,
   xxd,
   perl,
   installShellFiles,
@@ -26,17 +28,19 @@ in
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "mmseqs2";
-  version = "18-8cc5c";
+  version = "20-ae60e";
 
   src = fetchFromGitHub {
     owner = "soedinglab";
     repo = "mmseqs2";
     tag = finalAttrs.version;
-    hash = "sha256-xOdtAE6qpEOH13ubs7KEFAEwsYbB3a5t+QXTC+QxgLs=";
+    hash = "sha256-grBp+j8C9SaftCj45yzAEMX/AJxFHJui60fvtqr23nA=";
   };
 
   nativeBuildInputs = [
     cmake
+    cargo
+    rustc
     xxd
     perl
     installShellFiles
@@ -46,6 +50,7 @@ stdenv.mkDerivation (finalAttrs: {
   ];
 
   cmakeFlags = [
+    (lib.cmakeFeature "VERSION_OVERRIDE" finalAttrs.version)
     (lib.cmakeBool "HAVE_AVX2" enableAvx2)
     (lib.cmakeBool "HAVE_SSE4_1" enableSse4_1)
     (lib.cmakeBool "HAVE_MPI" enableMpi)
