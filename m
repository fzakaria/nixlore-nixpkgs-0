From: "Ivan Malison" <IvanMalison@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] cmtk: handle wrapper invocation without arguments
Date: Mon, 09 Feb 2026 06:46:40 +0000
Message-ID: <488619.patch.be21f1f1b3c1@nixpkgs.nixlore.dev>
In-Reply-To: <488619@nixpkgs.nixlore.dev>
References: <488619@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/488619/commits/be21f1f1b3c16ccdb2b6fed90f9f840f66ae8493
X-GitHub-Login: colonelpanic8
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/cm/cmtk/package.nix | 8 ++++++++
 1 file changed, 8 insertions(+)

diff --git a/pkgs/by-name/cm/cmtk/package.nix b/pkgs/by-name/cm/cmtk/package.nix
index acee63f2fcec..8abe4e0fd238 100644
--- a/pkgs/by-name/cm/cmtk/package.nix
+++ b/pkgs/by-name/cm/cmtk/package.nix
@@ -31,6 +31,14 @@ stdenv.mkDerivation (finalAttrs: {
       'EXPORT_LIBRARY_DEPENDENCIES(''${CMTK_BINARY_DIR}/CMTKLibraryDepends.cmake)' ""
     substituteInPlace CMakeLists.txt --replace-fail \
       'INSTALL(FILES ''${CMTK_BINARY_DIR}/CMTKLibraryDepends.cmake DESTINATION ''${CMTK_INSTALL_LIB_DIR} COMPONENT libraries)' ""
+    substituteInPlace scripts/cmtk.in --replace-fail \
+      'CMD=$1' \
+      'if [ "$#" -eq 0 ]; then
+          echo "Usage: cmtk <command> [arguments...]" >&2
+          exit 1
+       fi
+
+       CMD=$1'
   '';
 
   nativeBuildInputs = [ cmake ];
