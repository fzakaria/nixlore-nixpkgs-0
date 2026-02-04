From: "Josh Godsiff" <josh.godsiff@corro.co>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/5] smithy-cli: Move version into mkDerivation
Date: Wed, 04 Feb 2026 03:56:47 +0000
Message-ID: <486815.patch.a7ba97ca97be@nixpkgs.nixlore.dev>
In-Reply-To: <486815@nixpkgs.nixlore.dev>
References: <486815@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/486815/commits/a7ba97ca97be007899979388726f973ac9343b8e
X-GitHub-Login: joshgodsiff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/sm/smithy-cli/package.nix | 8 +++-----
 1 file changed, 3 insertions(+), 5 deletions(-)

diff --git a/pkgs/by-name/sm/smithy-cli/package.nix b/pkgs/by-name/sm/smithy-cli/package.nix
index ebee4d926684..f815e83a18e0 100644
--- a/pkgs/by-name/sm/smithy-cli/package.nix
+++ b/pkgs/by-name/sm/smithy-cli/package.nix
@@ -9,8 +9,6 @@
 }:
 
 let
-  version = "1.67.0";
-
   sources = {
     x86_64-linux = {
       platform = "linux-x86_64";
@@ -36,10 +34,10 @@ let
 in
 stdenvNoCC.mkDerivation (finalAttrs: {
   pname = "smithy-cli";
-  inherit version;
+  version = "1.67.0";
 
   src = fetchzip {
-    url = "https://github.com/smithy-lang/smithy/releases/download/${version}/smithy-cli-${source.platform}.zip";
+    url = "https://github.com/smithy-lang/smithy/releases/download/${finalAttrs.version}/smithy-cli-${source.platform}.zip";
     hash = source.hash;
   };
 
@@ -105,7 +103,7 @@ stdenvNoCC.mkDerivation (finalAttrs: {
   meta = {
     description = "CLI for the Smithy interface definition language (IDL)";
     homepage = "https://smithy.io/";
-    changelog = "https://github.com/smithy-lang/smithy/releases/tag/${version}";
+    changelog = "https://github.com/smithy-lang/smithy/releases/tag/${finalAttrs.version}";
     sourceProvenance = with lib.sourceTypes; [ binaryBytecode ];
     license = lib.licenses.asl20;
     mainProgram = "smithy";
