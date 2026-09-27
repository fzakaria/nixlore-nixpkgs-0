From: "Irgendeinwer" <irgendeinwer@proton.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] rush-lyrics: support aarch64-linux
Date: Sun, 27 Sep 2026 17:33:04 +0000
Message-ID: <567570.patch.f6c4ab74b8d5@nixpkgs.nixlore.dev>
In-Reply-To: <567570@nixpkgs.nixlore.dev>
References: <567570@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/567570/commits/f6c4ab74b8d52c1bfb3d92b4c799e72e6425f905
X-GitHub-Login: Irgendeinwer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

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
