From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] diylc: 5.11.0 -> 6.2.0
Date: Thu, 26 Mar 2026 23:12:40 +0000
Message-ID: <503883.patch.f770561f95ec@nixpkgs.nixlore.dev>
In-Reply-To: <503883@nixpkgs.nixlore.dev>
References: <503883@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/503883/commits/f770561f95ec7f56c41cc313aba5c490537cec27
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/di/diylc/package.nix | 10 +++++-----
 1 file changed, 5 insertions(+), 5 deletions(-)

diff --git a/pkgs/by-name/di/diylc/package.nix b/pkgs/by-name/di/diylc/package.nix
index 0c01ca336316..e0a669ef5202 100644
--- a/pkgs/by-name/di/diylc/package.nix
+++ b/pkgs/by-name/di/diylc/package.nix
@@ -5,17 +5,17 @@
   copyDesktopItems,
   makeDesktopItem,
   unzip,
-  jdk17,
+  jdk21,
   makeBinaryWrapper,
 }:
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "diylc";
-  version = "5.11.0";
+  version = "6.2.0";
 
   src = fetchurl {
     url = "https://github.com/bancika/diy-layout-creator/releases/download/v${finalAttrs.version}/diylc-${finalAttrs.version}-universal.zip";
-    hash = "sha256-peSxUdlqcS0gvlSzf6OgC0vJ6FIounauY0TaMjDX0ZI=";
+    hash = "sha256-ZHGsxQJ6NE8YmQyGnHavhxzgp/6J3z/0XY0Duch9boU=";
   };
 
   nativeBuildInputs = [
@@ -51,8 +51,8 @@ stdenv.mkDerivation (finalAttrs: {
     install -Dm755 run.sh $out/app/diylc/run.sh
     patchShebangs $out/app/diylc/run.sh
     substituteInPlace $out/app/diylc/run.sh \
-      --replace-fail '$(which java)' "${jdk17}/bin/java" \
-      --replace-fail "exec java" "exec ${jdk17}/bin/java"
+      --replace-fail '$(which java)' "${jdk21}/bin/java" \
+      --replace-fail "exec java" "exec ${jdk21}/bin/java"
     mkdir $out/bin
     makeWrapper $out/app/diylc/run.sh $out/bin/diylc
 
