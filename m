From: "r-vdp" <ramses@well-founded.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 04/15] ente-desktop: add updateScript
Date: Fri, 30 Oct 2026 23:31:13 +0000
Message-ID: <581187.patch.2ade508aef50@nixpkgs.nixlore.dev>
In-Reply-To: <581187@nixpkgs.nixlore.dev>
References: <581187@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/581187/commits/2ade508aef5036c6596e46b1717b058b88826df5
X-GitHub-Login: teutat3s
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit cbe844f0262d3cc5a55cc1dba93044b4244615d5)
---
 pkgs/by-name/en/ente-desktop/package.nix | 14 ++++++++++++++
 1 file changed, 14 insertions(+)

diff --git a/pkgs/by-name/en/ente-desktop/package.nix b/pkgs/by-name/en/ente-desktop/package.nix
index 0a7ec3119b70..500309c2f3bf 100644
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
