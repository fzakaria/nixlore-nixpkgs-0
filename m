From: "Justin Restivo" <justin@restivo.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] deskreen: 2.0.4 -> 3.2.1
Date: Fri, 19 Dec 2025 03:49:51 +0000
Message-ID: <472261.patch.91873523ed3a@nixpkgs.nixlore.dev>
In-Reply-To: <472261@nixpkgs.nixlore.dev>
References: <472261@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/472261/commits/91873523ed3a334e13b1bae7f51df32690354e9e
X-GitHub-Login: DieracDelta
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/de/deskreen/package.nix | 39 +++++++++++++++++++---------
 1 file changed, 27 insertions(+), 12 deletions(-)

diff --git a/pkgs/by-name/de/deskreen/package.nix b/pkgs/by-name/de/deskreen/package.nix
index b8f091919bee..ccf80e717ba6 100644
--- a/pkgs/by-name/de/deskreen/package.nix
+++ b/pkgs/by-name/de/deskreen/package.nix
@@ -7,21 +7,33 @@
 
 stdenvNoCC.mkDerivation (finalAttrs: {
   pname = "deskreen";
-  version = "2.0.4";
+  version = "3.2.1";
+
+  src =
+    let
+      sources = {
+        x86_64-linux = {
+          arch = "x86_64";
+          hash = "sha256-yuz6F/sTWgH8YA710BxsCNTMYXUnC++f8DcefmugkvM=";
+        };
+        aarch64-linux = {
+          arch = "arm64";
+          hash = "sha256-SqbDHkXQHRbrH723ECHhyrYJcJnDG+9LawEWED6xT/k=";
+        };
+        # TODO more sources could be added
+      };
+    in
+    fetchurl {
+      url = "https://github.com/pavlobu/deskreen/releases/download/v${finalAttrs.version}/deskreen-ce-${finalAttrs.version}-${
+        sources.${stdenvNoCC.hostPlatform.system}.arch
+      }.AppImage";
+      inherit (sources.${stdenvNoCC.hostPlatform.system}) hash;
+    };
 
-  src = fetchurl {
-    url = "https://github.com/pavlobu/deskreen/releases/download/v${finalAttrs.version}/Deskreen-${finalAttrs.version}.AppImage";
-    hash = "sha256-0jI/mbXaXanY6ay2zn+dPWGvsqWRcF8aYHRvfGVsObE=";
-  };
   deskreenUnwrapped = appimageTools.wrapType2 {
-    inherit (finalAttrs) pname version;
-    src = finalAttrs.src;
+    inherit (finalAttrs) pname version src;
   };
 
-  buildInputs = [
-    finalAttrs.deskreenUnwrapped
-  ];
-
   dontUnpack = true;
   dontBuild = true;
 
@@ -42,6 +54,9 @@ stdenvNoCC.mkDerivation (finalAttrs: {
     maintainers = with lib.maintainers; [
       leo248
     ];
-    platforms = lib.platforms.linux;
+    platforms = [
+      "x86_64-linux"
+      "aarch64-linux"
+    ];
   };
 })
