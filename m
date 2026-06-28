From: "Gavin John" <gavinnjohn@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 05/12] liblsl: unvendor boost and pugixml
Date: Sun, 28 Jun 2026 07:14:02 +0000
Message-ID: <536218.patch.aa8a83715d66@nixpkgs.nixlore.dev>
In-Reply-To: <536218@nixpkgs.nixlore.dev>
References: <536218@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/536218/commits/aa8a83715d66973e5350e73c6a64f3540f81b30e
X-GitHub-Login: Pandapip1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/li/liblsl/package.nix | 8 ++++++++
 1 file changed, 8 insertions(+)

diff --git a/pkgs/by-name/li/liblsl/package.nix b/pkgs/by-name/li/liblsl/package.nix
index 7c4de86a9154..99f5bda4237d 100644
--- a/pkgs/by-name/li/liblsl/package.nix
+++ b/pkgs/by-name/li/liblsl/package.nix
@@ -3,6 +3,8 @@
   stdenv,
   lib,
   fetchFromGitHub,
+  boost,
+  pugixml,
   nix-update-script,
 }:
 
@@ -21,10 +23,16 @@ stdenv.mkDerivation (finalAttrs: {
   strictDeps = true;
   separateDebugInfo = true;
   nativeBuildInputs = [ cmake ];
+  buildInputs = [
+    boost
+    pugixml
+  ];
 
   cmakeFlags = [
     (lib.cmakeBool "LSL_UNIXFOLDERS" true)
     (lib.cmakeBool "LSL_FRAMEWORK" false)
+    (lib.cmakeBool "LSL_BUNDLED_BOOST" false)
+    (lib.cmakeBool "LSL_BUNDLED_PUGIXML" false)
   ];
 
   passthru.updateScript = nix-update-script { };
