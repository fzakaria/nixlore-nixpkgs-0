From: "Gaetan Lepage" <gaetan@glepage.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] dlpack: fix version in cmake file
Date: Wed, 02 Sep 2026 06:17:59 +0000
Message-ID: <559014.patch.9b4f670f9996@nixpkgs.nixlore.dev>
In-Reply-To: <559014@nixpkgs.nixlore.dev>
References: <559014@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/559014/commits/9b4f670f9996e9ea79bf694b5b8051a637ad9a6b
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/dl/dlpack/package.nix | 10 ++++++++++
 1 file changed, 10 insertions(+)

diff --git a/pkgs/by-name/dl/dlpack/package.nix b/pkgs/by-name/dl/dlpack/package.nix
index e8c0db107313..8f06b36e9b9f 100644
--- a/pkgs/by-name/dl/dlpack/package.nix
+++ b/pkgs/by-name/dl/dlpack/package.nix
@@ -19,6 +19,16 @@ stdenv.mkDerivation (finalAttrs: {
     hash = "sha256-kIHBgTYaHEmweRBFtRl1pXhOyQ5TEwU8dLUssTMEnpc=";
   };
 
+  postPatch =
+    # Fix outdated version in CMakeLists.txt. It makes dlpackConfigVersion.cmake advertise 0.6 and
+    # any call to `find_package(dlpack <1.x>)` fails.
+    ''
+      substituteInPlace CMakeLists.txt \
+        --replace-fail \
+          'project(dlpack VERSION 0.6 LANGUAGES C CXX)' \
+          'project(dlpack VERSION ${finalAttrs.version} LANGUAGES C CXX)'
+    '';
+
   nativeBuildInputs = [
     cmake
   ];
