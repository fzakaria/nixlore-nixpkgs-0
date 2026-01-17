From: "qbisi" <qbisicwate@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] pagmo2: fix pagmo interface include directory
Date: Sat, 17 Jan 2026 02:18:27 +0000
Message-ID: <480881.patch.6c5113fd1bd8@nixpkgs.nixlore.dev>
In-Reply-To: <480881@nixpkgs.nixlore.dev>
References: <480881@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/480881/commits/6c5113fd1bd803b4a077f512acfe7989f6322ba9
X-GitHub-Login: qbisi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/pa/pagmo2/package.nix | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/pkgs/by-name/pa/pagmo2/package.nix b/pkgs/by-name/pa/pagmo2/package.nix
index 04dd5b35123c..f2e1537d362d 100644
--- a/pkgs/by-name/pa/pagmo2/package.nix
+++ b/pkgs/by-name/pa/pagmo2/package.nix
@@ -47,6 +47,11 @@ stdenv.mkDerivation (finalAttrs: {
     (lib.cmakeBool "PAGMO_WITH_IPOPT" true)
   ];
 
+  postInstall = ''
+    substituteInPlace "$out"/lib/cmake/pagmo/pagmo_export.cmake \
+          --replace-fail 'INTERFACE_INCLUDE_DIRECTORIES "''${_IMPORT_PREFIX}/include"' 'INTERFACE_INCLUDE_DIRECTORIES ""'
+  '';
+
   env = {
     # Workaround clang17+ / lto bug
     # See https://github.com/esa/pagmo2/pull/585
