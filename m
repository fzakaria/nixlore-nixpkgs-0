From: "Guy Chronister" <guychronister@outlook.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 01/43] hyprshade: migrate to by-name
Date: Mon, 11 May 2026 22:15:26 +0000
Message-ID: <519173.patch.c56c5ce5c179@nixpkgs.nixlore.dev>
In-Reply-To: <519173@nixpkgs.nixlore.dev>
References: <519173@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/519173/commits/c56c5ce5c1790db589d63c6c8d341a1b6510c55f
X-GitHub-Login: guylamar2006
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../hyprwm/hyprshade/default.nix              | 48 -------------------
 pkgs/by-name/hy/hyprshade/package.nix         | 45 +++++++++++++++++
 pkgs/top-level/all-packages.nix               |  2 -
 3 files changed, 45 insertions(+), 50 deletions(-)
 delete mode 100644 pkgs/applications/window-managers/hyprwm/hyprshade/default.nix
 create mode 100644 pkgs/by-name/hy/hyprshade/package.nix

diff --git a/pkgs/applications/window-managers/hyprwm/hyprshade/default.nix b/pkgs/applications/window-managers/hyprwm/hyprshade/default.nix
deleted file mode 100644
index 13093dded9ac..000000000000
--- a/pkgs/applications/window-managers/hyprwm/hyprshade/default.nix
+++ /dev/null
@@ -1,48 +0,0 @@
-{
-  lib,
-  buildPythonPackage,
-  fetchFromGitHub,
-  hatchling,
-  more-itertools,
-  click,
-  hyprland,
-  makeWrapper,
-}:
-
-buildPythonPackage (finalAttrs: {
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
-    hatchling
-    makeWrapper
-  ];
-
-  propagatedBuildInputs = [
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
index 000000000000..a0a1b718a7b8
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
+  propagatedBuildInputs = [
+    python3Packages.more-itertools
+    python3Packages.click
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
index c4ecea237155..e3ff0b14b858 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -1786,8 +1786,6 @@ with pkgs;
     cairo = cairo.override { xcbSupport = true; };
   };
 
-  hyprshade = python3Packages.callPackage ../applications/window-managers/hyprwm/hyprshade { };
-
   hyprlandPlugins = recurseIntoAttrs (
     callPackage ../applications/window-managers/hyprwm/hyprland-plugins { }
   );
