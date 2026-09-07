From: "Irgendeinwer" <irgendeinwer@proton.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 09/12] rush-lyrics: support aarch64-linux
Date: Mon, 07 Sep 2026 11:48:53 +0000
Message-ID: <560856.patch.d607b01da201@nixpkgs.nixlore.dev>
In-Reply-To: <560856@nixpkgs.nixlore.dev>
References: <560856@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/560856/commits/d607b01da201cb267a6932d569531be4259cae12
X-GitHub-Login: Irgendeinwer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit f6c4ab74b8d52c1bfb3d92b4c799e72e6425f905)
---
 pkgs/by-name/ru/rush-lyrics/package.nix | 7 +++++++
 1 file changed, 7 insertions(+)

diff --git a/pkgs/by-name/ru/rush-lyrics/package.nix b/pkgs/by-name/ru/rush-lyrics/package.nix
index a5180bc0b032..8754ba5a6fe7 100644
--- a/pkgs/by-name/ru/rush-lyrics/package.nix
+++ b/pkgs/by-name/ru/rush-lyrics/package.nix
@@ -48,6 +48,12 @@ stdenv.mkDerivation (finalAttrs: {
     ./remove-android.patch
   ];
 
+  postPatch = ''
+    substituteInPlace desktopApp/build.gradle.kts \
+      --replace-fail 'implementation(compose.desktop.currentOs)' \
+                     $'implementation(compose.desktop.linux_x64)\n            implementation(compose.desktop.linux_arm64)'
+  '';
+
   nativeBuildInputs = [
     gradle_9
     makeWrapper
@@ -117,6 +123,7 @@ stdenv.mkDerivation (finalAttrs: {
     license = lib.licenses.gpl3Only;
     platforms = [
       "x86_64-linux"
+      "aarch64-linux"
     ];
     mainProgram = "rush-lyrics";
     maintainers = with lib.maintainers; [
