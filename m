From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] ijhttp: 252.23892.409 -> 261.25134.95
Date: Fri, 19 Dec 2025 09:34:49 +0000
Message-ID: <472327.patch.7d1ac2955441@nixpkgs.nixlore.dev>
In-Reply-To: <472327@nixpkgs.nixlore.dev>
References: <472327@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/472327/commits/7d1ac2955441b6ac02bae58c468f0527ded04993
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ij/ijhttp/package.nix | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/pkgs/by-name/ij/ijhttp/package.nix b/pkgs/by-name/ij/ijhttp/package.nix
index 6462a57078fe..a91020516d1f 100644
--- a/pkgs/by-name/ij/ijhttp/package.nix
+++ b/pkgs/by-name/ij/ijhttp/package.nix
@@ -1,6 +1,6 @@
 {
   fetchurl,
-  jdk17_headless,
+  jdk21_headless,
   lib,
   makeWrapper,
   stdenvNoCC,
@@ -9,11 +9,11 @@
 
 stdenvNoCC.mkDerivation (finalAttrs: {
   pname = "ijhttp";
-  version = "252.23892.409";
+  version = "261.25134.95";
 
   src = fetchurl {
     url = "https://download.jetbrains.com/resources/intellij/http-client/${finalAttrs.version}/intellij-http-client.zip";
-    hash = "sha256-yEEDG9NRYYj8K7+32FB3bJ+qPrVUL0/MMfPoBlol418=";
+    hash = "sha256-RlbpweLHmPvn/Xjtj8EkvAceu0bgJ3DhmKViaJ2jLJ0=";
   };
 
   nativeBuildInputs = [
@@ -28,7 +28,7 @@ stdenvNoCC.mkDerivation (finalAttrs: {
     mv lib $out/lib
     install -Dm755 ijhttp $out/lib/ijhttp
     makeWrapper $out/lib/ijhttp $out/bin/ijhttp \
-      --set JAVA_HOME ${jdk17_headless.home}
+      --set JAVA_HOME ${jdk21_headless.home}
 
     runHook postInstall
   '';
