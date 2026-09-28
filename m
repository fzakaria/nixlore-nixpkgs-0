From: "whoomee" <git@miglix.eu>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] microsoft-edge: specify meta.cpeParts
Date: Mon, 28 Sep 2026 22:13:34 +0000
Message-ID: <568040.patch.4d80685e5baf@nixpkgs.nixlore.dev>
In-Reply-To: <568040@nixpkgs.nixlore.dev>
References: <568040@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/568040/commits/4d80685e5bafc15cd04855913418b7429e0e2023
X-GitHub-Login: hesiod
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/mi/microsoft-edge/package.nix | 14 ++++++++++++--
 1 file changed, 12 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/mi/microsoft-edge/package.nix b/pkgs/by-name/mi/microsoft-edge/package.nix
index b9023e0be7b7..61134a8fd78b 100644
--- a/pkgs/by-name/mi/microsoft-edge/package.nix
+++ b/pkgs/by-name/mi/microsoft-edge/package.nix
@@ -185,7 +185,8 @@ let
   ];
 
   linux = stdenvNoCC.mkDerivation (finalAttrs: {
-    inherit pname meta;
+    inherit pname;
+    meta = meta // mkCpeParts finalAttrs.version;
     version = "154.0.4258.37";
 
     src = fetchurl {
@@ -295,7 +296,8 @@ let
   });
 
   darwin = stdenvNoCC.mkDerivation (finalAttrs: {
-    inherit pname meta;
+    inherit pname;
+    meta = meta // mkCpeParts finalAttrs.version;
     version = "154.0.4258.37";
     uuid = "f7dec597-801d-4c4b-ae51-c8a53c78925c";
 
@@ -361,6 +363,14 @@ let
     mainProgram = "microsoft-edge-stable";
   };
 
+  mkCpeParts = version: {
+    identifiers.cpeParts = {
+      vendor = "microsoft";
+      product = "edge_chromium";
+      inherit version;
+      update = "*";
+    };
+  };
 in
 if stdenvNoCC.hostPlatform.isDarwin then
   darwin
