From: "Kamil Monicz" <kamil@monicz.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] antigravity: disable update checks
Date: Thu, 20 Nov 2025 06:38:44 +0000
Message-ID: <463388.patch.59fd60b59444@nixpkgs.nixlore.dev>
In-Reply-To: <463388@nixpkgs.nixlore.dev>
References: <463388@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/463388/commits/59fd60b59444fafd64584bc47c228743972fb14d
X-GitHub-Login: Zaczero
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/an/antigravity/package.nix | 18 +++++++++++++++---
 1 file changed, 15 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/an/antigravity/package.nix b/pkgs/by-name/an/antigravity/package.nix
index c1fcd590fbba..b6600938b254 100644
--- a/pkgs/by-name/an/antigravity/package.nix
+++ b/pkgs/by-name/an/antigravity/package.nix
@@ -4,6 +4,7 @@
   callPackage,
   vscode-generic,
   fetchurl,
+  jq,
   buildFHSEnv,
   writeShellScript,
   coreutils,
@@ -21,7 +22,7 @@ let
   version = "1.11.3";
   vscodeVersion = "1.104.0";
 in
-callPackage vscode-generic {
+(callPackage vscode-generic {
   inherit
     commandLineArgs
     useVSCodeRipgrep
@@ -32,7 +33,7 @@ callPackage vscode-generic {
   pname = "antigravity";
 
   executableName = "antigravity";
-  longName = "Google Antigravity";
+  longName = "Antigravity";
   shortName = "Antigravity";
   libraryName = "antigravity";
   iconName = "antigravity";
@@ -90,4 +91,15 @@ callPackage vscode-generic {
       Zaczero
     ];
   };
-}
+}).overrideAttrs
+  (oldAttrs: {
+    # Disable update checks
+    nativeBuildInputs = (oldAttrs.nativeBuildInputs or [ ]) ++ [ jq ];
+    postPatch = (oldAttrs.postPatch or "") + ''
+      productJson="${
+        if stdenv.hostPlatform.isDarwin then "Contents/Resources" else "resources"
+      }/app/product.json"
+      data=$(jq 'del(.updateUrl)' "$productJson")
+      echo "$data" > "$productJson"
+    '';
+  })
