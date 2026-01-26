From: "just-written" <just-written@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/4] marktext-tkaixiang: use package.nix (sorry)
Date: Mon, 26 Jan 2026 18:21:06 +0000
Message-ID: <484102.patch.42b7a10adafe@nixpkgs.nixlore.dev>
In-Reply-To: <484102@nixpkgs.nixlore.dev>
References: <484102@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/484102/commits/42b7a10adafe6fb879eee47fe179597b8cea6162
X-GitHub-Login: just-written
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../by-name/ma/marktext-tkaixiang/default.nix | 44 -------------------
 .../by-name/ma/marktext-tkaixiang/package.nix | 44 +++++++++++++++++++
 2 files changed, 44 insertions(+), 44 deletions(-)
 delete mode 100644 pkgs/by-name/ma/marktext-tkaixiang/default.nix
 create mode 100644 pkgs/by-name/ma/marktext-tkaixiang/package.nix

diff --git a/pkgs/by-name/ma/marktext-tkaixiang/default.nix b/pkgs/by-name/ma/marktext-tkaixiang/default.nix
deleted file mode 100644
index d333b9efa5f0..000000000000
--- a/pkgs/by-name/ma/marktext-tkaixiang/default.nix
+++ /dev/null
@@ -1,44 +0,0 @@
-{
-  lib,
-  appimageTools,
-  fetchurl,
-  makeDesktopItem,
-}:
-let
-  desktopItem = makeDesktopItem {
-    name = "marktext";
-    desktopName = "MarkText (Tkaixiang fork)";
-    exec = "marktext %U";
-    icon = "marktext";
-    terminal = false;
-    categories = [
-      "Office"
-      "TextEditor"
-      "Utility"
-    ];
-  };
-in
-appimageTools.wrapType2 {
-  pname = "marktext";
-  version = "0.18.6";
-
-  src = fetchurl {
-    url = "https://github.com/Tkaixiang/marktext/releases/download/v0.18.6/marktext-linux-0.18.6.AppImage";
-    sha256 = "16asgv3laqi2wz22z3bi0ijic2nf20b3bi3srrdrwq2y3hyf0h7h";
-  };
-
-  extraInstallCommands = ''
-    install -Dm444 \
-        ${desktopItem}/share/applications/*.desktop \
-        $out/share/applications/marktext.desktop
-  '';
-
-  meta = with lib; {
-    description = "Unofficial MarkText fork maintained by Tkaixiang (AppImage)";
-    homepage = "https://github.com/Tkaixiang/marktext";
-    license = licenses.unfreeRedistributable;
-    platforms = [ "x86_64-linux" ];
-    sourceProvenance = with sourceTypes; [ binaryNativeCode ];
-    mainProgram = "marktext";
-  };
-}
diff --git a/pkgs/by-name/ma/marktext-tkaixiang/package.nix b/pkgs/by-name/ma/marktext-tkaixiang/package.nix
new file mode 100644
index 000000000000..d333b9efa5f0
--- /dev/null
+++ b/pkgs/by-name/ma/marktext-tkaixiang/package.nix
@@ -0,0 +1,44 @@
+{
+  lib,
+  appimageTools,
+  fetchurl,
+  makeDesktopItem,
+}:
+let
+  desktopItem = makeDesktopItem {
+    name = "marktext";
+    desktopName = "MarkText (Tkaixiang fork)";
+    exec = "marktext %U";
+    icon = "marktext";
+    terminal = false;
+    categories = [
+      "Office"
+      "TextEditor"
+      "Utility"
+    ];
+  };
+in
+appimageTools.wrapType2 {
+  pname = "marktext";
+  version = "0.18.6";
+
+  src = fetchurl {
+    url = "https://github.com/Tkaixiang/marktext/releases/download/v0.18.6/marktext-linux-0.18.6.AppImage";
+    sha256 = "16asgv3laqi2wz22z3bi0ijic2nf20b3bi3srrdrwq2y3hyf0h7h";
+  };
+
+  extraInstallCommands = ''
+    install -Dm444 \
+        ${desktopItem}/share/applications/*.desktop \
+        $out/share/applications/marktext.desktop
+  '';
+
+  meta = with lib; {
+    description = "Unofficial MarkText fork maintained by Tkaixiang (AppImage)";
+    homepage = "https://github.com/Tkaixiang/marktext";
+    license = licenses.unfreeRedistributable;
+    platforms = [ "x86_64-linux" ];
+    sourceProvenance = with sourceTypes; [ binaryNativeCode ];
+    mainProgram = "marktext";
+  };
+}
