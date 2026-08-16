From: "qubitnano" <146656568+qubitnano@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] starfox64recomp: fix building with gcc16
Date: Sun, 16 Aug 2026 03:46:37 +0000
Message-ID: <553200.patch.9b245a617789@nixpkgs.nixlore.dev>
In-Reply-To: <553200@nixpkgs.nixlore.dev>
References: <553200@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/553200/commits/9b245a61778999b12b2d1ec48721095176f11c1f
X-GitHub-Login: qubitnano
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/st/starfox64recomp/package.nix | 13 +++++++++++++
 1 file changed, 13 insertions(+)

diff --git a/pkgs/by-name/st/starfox64recomp/package.nix b/pkgs/by-name/st/starfox64recomp/package.nix
index 0dd43b4cb79b..28ad0a77198a 100644
--- a/pkgs/by-name/st/starfox64recomp/package.nix
+++ b/pkgs/by-name/st/starfox64recomp/package.nix
@@ -20,6 +20,7 @@
   n64recomp,
   sm64tools,
   directx-shader-compiler,
+  fetchpatch,
 }:
 
 let
@@ -61,6 +62,18 @@ llvmPackages_19.stdenv.mkDerivation (finalAttrs: {
   };
 
   strictDeps = true;
+  __structuredAttrs = true;
+
+  patches = [
+    # Fix building with gcc16
+    (fetchpatch {
+      name = "rmlui-cstdint.patch";
+      url = "https://github.com/mikke89/RmlUi/commit/8c27b0a5cb601a3c57ecddc6ce8769ca93a97cb8.patch";
+      stripLen = 1;
+      extraPrefix = "lib/RmlUi/";
+      hash = "sha256-oIyPlnBsLcrGIbylT16i5SLttyXmzF5ZP1js/JDRG3o=";
+    })
+  ];
 
   nativeBuildInputs = [
     cmake
