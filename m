From: "Alexander Rundberg" <alex@theshis.eu>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] kotlin-lsp: add support for aarch64-linux
Date: Fri, 13 Nov 2026 15:37:43 +0000
Message-ID: <587729.patch.481c73d1f31f@nixpkgs.nixlore.dev>
In-Reply-To: <587729@nixpkgs.nixlore.dev>
References: <587729@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/587729/commits/481c73d1f31f9eaa4e1d6c78a9776992dc9f9988
X-GitHub-Login: terminalnode
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ko/kotlin-lsp/package.nix | 24 +++++++++++++++++++++---
 1 file changed, 21 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/ko/kotlin-lsp/package.nix b/pkgs/by-name/ko/kotlin-lsp/package.nix
index caabaa01c18a..e4d88b3c2312 100644
--- a/pkgs/by-name/ko/kotlin-lsp/package.nix
+++ b/pkgs/by-name/ko/kotlin-lsp/package.nix
@@ -9,12 +9,27 @@
   versionCheckHook,
 }:
 
+let
+  sources = {
+    x86_64-linux = {
+      suffix = "";
+      hash = "sha256-TzJu1YaT1n7FUqX572ykGwkR2DYJxUgkHucKdgOurMU=";
+    };
+    aarch64-linux = {
+      suffix = "-aarch64";
+      hash = "sha256-noXfn0iWYirdMIqamJeyYWXqRS8r+EB0FbpHx1dhPw4=";
+    };
+  };
+  source =
+    sources.${stdenv.hostPlatform.system}
+      or (throw "kotlin-lsp: unsupported system ${stdenv.hostPlatform.system}");
+in
 stdenv.mkDerivation (finalAttrs: {
   pname = "kotlin-lsp";
   version = "271.3588.0";
   src = fetchzip {
-    url = "https://download.jetbrains.com/language-server/kotlin-server/${finalAttrs.version}/kotlin-server-${finalAttrs.version}.tar.gz";
-    hash = "sha256-TzJu1YaT1n7FUqX572ykGwkR2DYJxUgkHucKdgOurMU=";
+    url = "https://download.jetbrains.com/language-server/kotlin-server/${finalAttrs.version}/kotlin-server-${finalAttrs.version}${source.suffix}.tar.gz";
+    inherit (source) hash;
   };
 
   passthru.updateScript = nix-update-script {
@@ -57,7 +72,10 @@ stdenv.mkDerivation (finalAttrs: {
       Language Server Protocol implementation for Kotlin, based on IntelliJ IDEA.
     '';
     maintainers = with lib.maintainers; [ terminalnode ];
-    platforms = [ "x86_64-linux" ];
+    platforms = [
+      "x86_64-linux"
+      "aarch64-linux"
+    ];
     license = lib.licenses.asl20;
     sourceProvenance = [
       lib.sourceTypes.binaryNativeCode
