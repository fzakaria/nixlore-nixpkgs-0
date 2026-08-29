From: "r-vdp" <ramses@well-founded.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/4] ente-desktop: add updateScript
Date: Sat, 29 Aug 2026 19:22:08 +0000
Message-ID: <557792.patch.cbe844f0262d@nixpkgs.nixlore.dev>
In-Reply-To: <557792@nixpkgs.nixlore.dev>
References: <557792@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/557792/commits/cbe844f0262d3cc5a55cc1dba93044b4244615d5
X-GitHub-Login: wrench-exile-legacy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/en/ente-desktop/package.nix | 14 ++++++++++++++
 1 file changed, 14 insertions(+)

diff --git a/pkgs/by-name/en/ente-desktop/package.nix b/pkgs/by-name/en/ente-desktop/package.nix
index c64b14dc46b6..e172c3f548b8 100644
--- a/pkgs/by-name/en/ente-desktop/package.nix
+++ b/pkgs/by-name/en/ente-desktop/package.nix
@@ -18,6 +18,8 @@
   vips,
 
   wasm-bindgen-cli_0_2_125,
+
+  nix-update-script,
 }:
 let
   version = "1.7.27";
@@ -172,6 +174,18 @@ buildNpmPackage (finalAttrs: {
     })
   ];
 
+  passthru = {
+    inherit webApp;
+    updateScript = nix-update-script {
+      extraArgs = [
+        "--version-regex"
+        "photos-desktop-v(.*)"
+        "--subpackage"
+        "webApp"
+      ];
+    };
+  };
+
   meta = {
     description = "Desktop (Electron) client for Ente Photos";
     homepage = "https://ente.io/";
