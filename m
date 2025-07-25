From: "aleksana" <me@aleksana.moe>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] wdisplays: 1.1.1 -> 1.1.3
Date: Fri, 25 Jul 2025 14:35:03 +0000
Message-ID: <428361.patch.0ab3975a18b0@nixpkgs.nixlore.dev>
In-Reply-To: <428361@nixpkgs.nixlore.dev>
References: <428361@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/428361/commits/0ab3975a18b003674d9e7db6c8ee5ffc10eae2de
X-GitHub-Login: Aleksanaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/wd/wdisplays/package.nix | 26 +++++++++++++-------------
 1 file changed, 13 insertions(+), 13 deletions(-)

diff --git a/pkgs/by-name/wd/wdisplays/package.nix b/pkgs/by-name/wd/wdisplays/package.nix
index 0f74c294abfa..e7f5f3e99cb7 100644
--- a/pkgs/by-name/wd/wdisplays/package.nix
+++ b/pkgs/by-name/wd/wdisplays/package.nix
@@ -14,7 +14,14 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "wdisplays";
-  version = "1.1.1";
+  version = "1.1.3";
+
+  src = fetchFromGitHub {
+    owner = "artizirk";
+    repo = "wdisplays";
+    tag = finalAttrs.version;
+    hash = "sha256-KabaW2BH4zAS0xWkzCM8YaAnP/hkZL7Wq3EARantRis=";
+  };
 
   nativeBuildInputs = [
     meson
@@ -30,19 +37,12 @@ stdenv.mkDerivation (finalAttrs: {
     wayland
   ];
 
-  src = fetchFromGitHub {
-    owner = "artizirk";
-    repo = "wdisplays";
-    rev = finalAttrs.version;
-    sha256 = "sha256-dtvP930ChiDRT60xq6xBDU6k+zHnkrAkxkKz2FxlzRs=";
-  };
-
-  meta = with lib; {
+  meta = {
     description = "Graphical application for configuring displays in Wayland compositors";
-    homepage = "https://github.com/luispabon/wdisplays";
-    maintainers = with maintainers; [ ma27 ];
-    license = licenses.gpl3Plus;
-    platforms = platforms.linux;
+    homepage = "https://github.com/artizirk/wdisplays";
+    maintainers = with lib.maintainers; [ ma27 ];
+    license = lib.licenses.gpl3Plus;
+    platforms = lib.platforms.linux;
     mainProgram = "wdisplays";
   };
 })
