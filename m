From: "Robert Scott" <robert.scott@digital.cabinet-office.gov.uk>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/4] python3Packages.tables: add patch for c-blosc2 3.x compatibility
Date: Sat, 17 Oct 2026 10:58:03 +0000
Message-ID: <575212.patch.9caf94f2ca1e@nixpkgs.nixlore.dev>
In-Reply-To: <575212@nixpkgs.nixlore.dev>
References: <575212@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/575212/commits/9caf94f2ca1e670b19ae34b9048d727da47718fd
X-GitHub-Login: risicle
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/tables/default.nix | 11 +++++++++++
 1 file changed, 11 insertions(+)

diff --git a/pkgs/development/python-modules/tables/default.nix b/pkgs/development/python-modules/tables/default.nix
index 41e0a2067c98..51f0492159dc 100644
--- a/pkgs/development/python-modules/tables/default.nix
+++ b/pkgs/development/python-modules/tables/default.nix
@@ -1,6 +1,7 @@
 {
   lib,
   fetchFromGitHub,
+  fetchpatch,
   buildPythonPackage,
   stdenv,
 
@@ -43,6 +44,16 @@ buildPythonPackage (finalAttrs: {
     fetchSubmodules = true;
   };
 
+  patches = [
+    # included in next release
+    (fetchpatch {
+      name = "c-blosc2-3.x-compat.patch";
+      url = "https://github.com/PyTables/PyTables/commit/5270dc217aae8bfe30d27da1fd1ed635df00f1a9.patch";
+      includes = [ "hdf5-blosc2/src/blosc2_filter.c" ];
+      hash = "sha256-TgUWNuTHZucI2skqPZY/JMumT4m3fePWyGP7oLn2ukI=";
+    })
+  ];
+
   build-system = [
     cython
     setuptools
