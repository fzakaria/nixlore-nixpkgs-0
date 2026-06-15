From: "TomaSajt" <62384384+TomaSajt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 12/38] hyprshade: migrate to by-name
Date: Mon, 15 Jun 2026 15:02:01 +0000
Message-ID: <531983.patch.de1ca5536f9a@nixpkgs.nixlore.dev>
In-Reply-To: <531983@nixpkgs.nixlore.dev>
References: <531983@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/531983/commits/de1ca5536f9a53d0f22c0e9908baefb304435548
X-GitHub-Login: TomaSajt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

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
index 6777e8244728..b66056a16e82 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -1723,8 +1723,6 @@ with pkgs;
     cairo = cairo.override { xcbSupport = true; };
   };
 
-  hyprshade = callPackage ../applications/window-managers/hyprwm/hyprshade { };
-
   hyprlandPlugins = recurseIntoAttrs (
     callPackage ../applications/window-managers/hyprwm/hyprland-plugins { }
   );
