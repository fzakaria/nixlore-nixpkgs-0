From: "TomaSajt" <62384384+TomaSajt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 12/38] hyprshade: migrate to by-name
Date: Mon, 15 Jun 2026 15:52:48 +0000
Message-ID: <532002.patch.157fd31b479f@nixpkgs.nixlore.dev>
In-Reply-To: <532002@nixpkgs.nixlore.dev>
References: <532002@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/532002/commits/157fd31b479fb6d087a86e143320b678720e95d8
X-GitHub-Login: TomaSajt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit de1ca5536f9a53d0f22c0e9908baefb304435548)
---
 .../hyprwm/hyprshade/default.nix              | 45 -------------------
 pkgs/by-name/hy/hyprshade/package.nix         | 45 +++++++++++++++++++
 pkgs/top-level/all-packages.nix               |  2 -
 3 files changed, 45 insertions(+), 47 deletions(-)
 delete mode 100644 pkgs/applications/window-managers/hyprwm/hyprshade/default.nix
 create mode 100644 pkgs/by-name/hy/hyprshade/package.nix

diff --git a/pkgs/applications/window-managers/hyprwm/hyprshade/default.nix b/pkgs/applications/window-managers/hyprwm/hyprshade/default.nix
deleted file mode 100644
index 79f4342066c0..000000000000
--- a/pkgs/applications/window-managers/hyprwm/hyprshade/default.nix
+++ /dev/null
@@ -1,45 +0,0 @@
-{
-  lib,
-  python3Packages,
-  fetchFromGitHub,
-  hyprland,
-  makeWrapper,
-}:
-
-python3Packages.buildPythonPackage (finalAttrs: {
-  pname = "hyprshade";
-  version = "4.0.1";
-  pyproject = true;
-
-  src = fetchFromGitHub {
-    owner = "loqusion";
-    repo = "hyprshade";
-    tag = finalAttrs.version;
-    hash = "sha256-zK8i2TePJ4cEtGXe/dssHWg+ioCTo1NyqzInQhMaB8w=";
-  };
-
-  nativeBuildInputs = [
-    python3Packages.hatchling
-    makeWrapper
-  ];
-
-  propagatedBuildInputs = with python3Packages; [
-    more-itertools
-    click
-  ];
-
-  postFixup = ''
-    wrapProgram $out/bin/hyprshade \
-      --set HYPRSHADE_SHADERS_DIR $out/share/hyprshade/shaders \
-      --prefix PATH : ${lib.makeBinPath [ hyprland ]}
-  '';
-
-  meta = {
-    homepage = "https://github.com/loqusion/hyprshade";
-    description = "Hyprland shade configuration tool";
-    mainProgram = "hyprshade";
-    license = lib.licenses.mit;
-    maintainers = with lib.maintainers; [ willswats ];
-    platforms = lib.platforms.linux;
-  };
-})
diff --git a/pkgs/by-name/hy/hyprshade/package.nix b/pkgs/by-name/hy/hyprshade/package.nix
new file mode 100644
index 000000000000..79f4342066c0
--- /dev/null
+++ b/pkgs/by-name/hy/hyprshade/package.nix
@@ -0,0 +1,45 @@
+{
+  lib,
+  python3Packages,
+  fetchFromGitHub,
+  hyprland,
+  makeWrapper,
+}:
+
+python3Packages.buildPythonPackage (finalAttrs: {
+  pname = "hyprshade";
+  version = "4.0.1";
+  pyproject = true;
+
+  src = fetchFromGitHub {
+    owner = "loqusion";
+    repo = "hyprshade";
+    tag = finalAttrs.version;
+    hash = "sha256-zK8i2TePJ4cEtGXe/dssHWg+ioCTo1NyqzInQhMaB8w=";
+  };
+
+  nativeBuildInputs = [
+    python3Packages.hatchling
+    makeWrapper
+  ];
+
+  propagatedBuildInputs = with python3Packages; [
+    more-itertools
+    click
+  ];
+
+  postFixup = ''
+    wrapProgram $out/bin/hyprshade \
+      --set HYPRSHADE_SHADERS_DIR $out/share/hyprshade/shaders \
+      --prefix PATH : ${lib.makeBinPath [ hyprland ]}
+  '';
+
+  meta = {
+    homepage = "https://github.com/loqusion/hyprshade";
+    description = "Hyprland shade configuration tool";
+    mainProgram = "hyprshade";
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [ willswats ];
+    platforms = lib.platforms.linux;
+  };
+})
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index cacb4d248783..4bbf625febf4 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -1742,8 +1742,6 @@ with pkgs;
     cairo = cairo.override { xcbSupport = true; };
   };
 
-  hyprshade = callPackage ../applications/window-managers/hyprwm/hyprshade { };
-
   hyprlandPlugins = recurseIntoAttrs (
     callPackage ../applications/window-managers/hyprwm/hyprland-plugins { }
   );
