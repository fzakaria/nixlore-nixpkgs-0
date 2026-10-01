From: "Mike Purvis" <mike.purvis@simberobotics.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] pagmo2: split dev output
Date: Thu, 01 Oct 2026 20:27:32 +0000
Message-ID: <569163.patch.e051cf8198fe@nixpkgs.nixlore.dev>
In-Reply-To: <569163@nixpkgs.nixlore.dev>
References: <569163@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/569163/commits/e051cf8198fe087fa9d98c1242f0f56c45f6445d
X-GitHub-Login: mikepurvis
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: Claude Code (Claude Opus 5.5)
---
 pkgs/by-name/pa/pagmo2/package.nix | 15 +++++++++++++++
 1 file changed, 15 insertions(+)

diff --git a/pkgs/by-name/pa/pagmo2/package.nix b/pkgs/by-name/pa/pagmo2/package.nix
index 8b3b3c19084e..8363c3346083 100644
--- a/pkgs/by-name/pa/pagmo2/package.nix
+++ b/pkgs/by-name/pa/pagmo2/package.nix
@@ -32,6 +32,21 @@ stdenv.mkDerivation (finalAttrs: {
     ./cxx20-bfe-test.patch
   ];
 
+  outputs = [
+    "out"
+    "dev"
+  ];
+
+  # The installed CMake package hardcodes $out as its import prefix, so the
+  # headers must be installed to (and exported from) $dev directly rather
+  # than moved there after install.
+  postPatch = ''
+    substituteInPlace CMakeLists.txt \
+      --replace-fail '$<INSTALL_INTERFACE:include>' '$<INSTALL_INTERFACE:''${CMAKE_INSTALL_INCLUDEDIR}>' \
+      --replace-fail 'DESTINATION include)' 'DESTINATION ''${CMAKE_INSTALL_INCLUDEDIR})' \
+      --replace-fail 'DESTINATION include/pagmo)' 'DESTINATION ''${CMAKE_INSTALL_INCLUDEDIR}/pagmo)'
+  '';
+
   nativeBuildInputs = [ cmake ];
 
   buildInputs = [
