From: "Guy Chronister" <guychronister@outlook.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 19/44] i3-layout-manager: migrate to by-name
Date: Wed, 18 Feb 2026 16:33:06 +0000
Message-ID: <491803.patch.d1abab4558a4@nixpkgs.nixlore.dev>
In-Reply-To: <491803@nixpkgs.nixlore.dev>
References: <491803@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/491803/commits/d1abab4558a4b9aa0eba8a8d22541312746b21e5
X-GitHub-Login: guylamar2006
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../window-managers/i3/layout-manager.nix     | 62 -------------------
 pkgs/by-name/i3/i3-layout-manager/package.nix | 62 +++++++++++++++++++
 pkgs/top-level/all-packages.nix               |  2 -
 3 files changed, 62 insertions(+), 64 deletions(-)
 delete mode 100644 pkgs/applications/window-managers/i3/layout-manager.nix
 create mode 100644 pkgs/by-name/i3/i3-layout-manager/package.nix

diff --git a/pkgs/applications/window-managers/i3/layout-manager.nix b/pkgs/applications/window-managers/i3/layout-manager.nix
deleted file mode 100644
index a52de5e6bb54..000000000000
--- a/pkgs/applications/window-managers/i3/layout-manager.nix
+++ /dev/null
@@ -1,62 +0,0 @@
-{
-  lib,
-  stdenv,
-  fetchFromGitHub,
-  vim,
-  makeWrapper,
-  jq,
-  rofi,
-  xrandr,
-  xdotool,
-  i3,
-  gawk,
-  libnotify,
-}:
-
-let
-  path = lib.makeBinPath [
-    vim
-    jq
-    rofi
-    xrandr
-    xdotool
-    i3
-    gawk
-    libnotify
-  ];
-in
-
-stdenv.mkDerivation {
-  pname = "i3-layout-manager";
-  version = "unstable-2020-05-04";
-
-  src = fetchFromGitHub {
-    owner = "klaxalk";
-    repo = "i3-layout-manager";
-    rev = "df54826bba351d8bcd7ebeaf26c07c713af7912c";
-    sha256 = "0ccvr43yp26fnh5d82cw7jcfq2sbxzzmdx2cp15bmxr8ixr8knc3";
-  };
-
-  nativeBuildInputs = [ makeWrapper ];
-
-  dontBuild = true;
-
-  installPhase = ''
-    runHook preInstall
-
-    install -D layout_manager.sh $out/bin/layout_manager
-    wrapProgram $out/bin/layout_manager \
-      --prefix PATH : "${path}"
-
-    runHook postInstall
-  '';
-
-  meta = {
-    homepage = "https://github.com/klaxalk/i3-layout-manager";
-    description = "Saving, loading and managing layouts for i3wm";
-    mainProgram = "layout_manager";
-    license = lib.licenses.mit;
-    platforms = lib.platforms.linux;
-    maintainers = [ ];
-  };
-}
diff --git a/pkgs/by-name/i3/i3-layout-manager/package.nix b/pkgs/by-name/i3/i3-layout-manager/package.nix
new file mode 100644
index 000000000000..a52de5e6bb54
--- /dev/null
+++ b/pkgs/by-name/i3/i3-layout-manager/package.nix
@@ -0,0 +1,62 @@
+{
+  lib,
+  stdenv,
+  fetchFromGitHub,
+  vim,
+  makeWrapper,
+  jq,
+  rofi,
+  xrandr,
+  xdotool,
+  i3,
+  gawk,
+  libnotify,
+}:
+
+let
+  path = lib.makeBinPath [
+    vim
+    jq
+    rofi
+    xrandr
+    xdotool
+    i3
+    gawk
+    libnotify
+  ];
+in
+
+stdenv.mkDerivation {
+  pname = "i3-layout-manager";
+  version = "unstable-2020-05-04";
+
+  src = fetchFromGitHub {
+    owner = "klaxalk";
+    repo = "i3-layout-manager";
+    rev = "df54826bba351d8bcd7ebeaf26c07c713af7912c";
+    sha256 = "0ccvr43yp26fnh5d82cw7jcfq2sbxzzmdx2cp15bmxr8ixr8knc3";
+  };
+
+  nativeBuildInputs = [ makeWrapper ];
+
+  dontBuild = true;
+
+  installPhase = ''
+    runHook preInstall
+
+    install -D layout_manager.sh $out/bin/layout_manager
+    wrapProgram $out/bin/layout_manager \
+      --prefix PATH : "${path}"
+
+    runHook postInstall
+  '';
+
+  meta = {
+    homepage = "https://github.com/klaxalk/i3-layout-manager";
+    description = "Saving, loading and managing layouts for i3wm";
+    mainProgram = "layout_manager";
+    license = lib.licenses.mit;
+    platforms = lib.platforms.linux;
+    maintainers = [ ];
+  };
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 7d1162170635..b03ebd4caa8b 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -9505,8 +9505,6 @@ with pkgs;
 
   sway-contrib = recurseIntoAttrs (callPackages ../applications/misc/sway-contrib { });
 
-  i3-layout-manager = callPackage ../applications/window-managers/i3/layout-manager.nix { };
-
   i3-ratiosplit = callPackage ../applications/window-managers/i3/i3-ratiosplit.nix { };
 
   i3blocks = callPackage ../applications/window-managers/i3/blocks.nix { };
