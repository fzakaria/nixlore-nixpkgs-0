From: "whoomee" <git@miglix.eu>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] google-chrome: specify meta.cpeParts
Date: Mon, 28 Sep 2026 22:13:33 +0000
Message-ID: <568040.patch.fd64078631c8@nixpkgs.nixlore.dev>
In-Reply-To: <568040@nixpkgs.nixlore.dev>
References: <568040@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/568040/commits/fd64078631c876d1718d5f0e011d9a8a9e1c8bf7
X-GitHub-Login: hesiod
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/go/google-chrome/package.nix | 15 +++++++++++++--
 1 file changed, 13 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/go/google-chrome/package.nix b/pkgs/by-name/go/google-chrome/package.nix
index d2f3785d8caa..c882667a7c18 100644
--- a/pkgs/by-name/go/google-chrome/package.nix
+++ b/pkgs/by-name/go/google-chrome/package.nix
@@ -179,7 +179,8 @@ let
   ];
 
   linux = stdenvNoCC.mkDerivation (finalAttrs: {
-    inherit pname meta;
+    inherit pname;
+    meta = meta // mkCpeParts finalAttrs.version;
     version = "154.0.8037.57";
 
     src =
@@ -305,7 +306,8 @@ let
   });
 
   darwin = stdenvNoCC.mkDerivation (finalAttrs: {
-    inherit pname meta;
+    inherit pname;
+    meta = meta // mkCpeParts finalAttrs.version;
     version = "154.0.8037.58";
 
     src = fetchurl {
@@ -365,6 +367,15 @@ let
     sourceProvenance = with lib.sourceTypes; [ binaryNativeCode ];
     mainProgram = "google-chrome-stable";
   };
+
+  mkCpeParts = version: {
+    identifiers.cpeParts = {
+      vendor = "google";
+      product = "chrome";
+      update = "*";
+      inherit version;
+    };
+  };
 in
 if stdenvNoCC.hostPlatform.isDarwin then
   darwin
