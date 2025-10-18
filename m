From: "pancaek" <20342389+pancaek@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 04/29] lv2lint: modernize, move to by-name/
Date: Sat, 18 Oct 2025 15:24:36 +0000
Message-ID: <453254.patch.eaa8f44da9e5@nixpkgs.nixlore.dev>
In-Reply-To: <453254@nixpkgs.nixlore.dev>
References: <453254@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/453254/commits/eaa8f44da9e5e4be5c736a2a0f0039b301dad312
X-GitHub-Login: pancaek
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/audio/lv2lint/default.nix | 55 ---------------------
 pkgs/by-name/lv/lv2lint/package.nix         | 55 +++++++++++++++++++++
 pkgs/top-level/all-packages.nix             |  2 -
 3 files changed, 55 insertions(+), 57 deletions(-)
 delete mode 100644 pkgs/applications/audio/lv2lint/default.nix
 create mode 100644 pkgs/by-name/lv/lv2lint/package.nix

diff --git a/pkgs/applications/audio/lv2lint/default.nix b/pkgs/applications/audio/lv2lint/default.nix
deleted file mode 100644
index c35e27767537..000000000000
--- a/pkgs/applications/audio/lv2lint/default.nix
+++ /dev/null
@@ -1,55 +0,0 @@
-{
-  stdenv,
-  lib,
-  fetchFromSourcehut,
-  pkg-config,
-  meson,
-  ninja,
-  lv2,
-  lilv,
-  curl,
-  elfutils,
-  xorg,
-}:
-
-stdenv.mkDerivation (finalAttrs: {
-  pname = "lv2lint";
-  version = "0.16.2";
-
-  src = fetchFromSourcehut {
-    domain = "open-music-kontrollers.ch";
-    owner = "~hp";
-    repo = "lv2lint";
-    rev = finalAttrs.version;
-    hash = "sha256-NkzbKteLZ+P+Py+CMOYYipvu6psDslWnM1MAV1XB0TM=";
-  };
-
-  nativeBuildInputs = [
-    pkg-config
-    meson
-    ninja
-  ];
-
-  buildInputs = [
-    lv2
-    lilv
-    curl
-    elfutils
-    xorg.libX11
-  ];
-
-  mesonFlags = [
-    (lib.mesonEnable "online-tests" true)
-    (lib.mesonEnable "elf-tests" true)
-    (lib.mesonEnable "x11-tests" true)
-  ];
-
-  meta = with lib; {
-    description = "Check whether a given LV2 plugin is up to the specification";
-    homepage = "https://git.open-music-kontrollers.ch/~hp/lv2lint";
-    license = licenses.artistic2;
-    maintainers = [ maintainers.magnetophon ];
-    platforms = platforms.linux;
-    mainProgram = "lv2lint";
-  };
-})
diff --git a/pkgs/by-name/lv/lv2lint/package.nix b/pkgs/by-name/lv/lv2lint/package.nix
new file mode 100644
index 000000000000..96204f473a26
--- /dev/null
+++ b/pkgs/by-name/lv/lv2lint/package.nix
@@ -0,0 +1,55 @@
+{
+  stdenv,
+  lib,
+  fetchFromSourcehut,
+  pkg-config,
+  meson,
+  ninja,
+  lv2,
+  lilv,
+  curl,
+  elfutils,
+  xorg,
+}:
+
+stdenv.mkDerivation (finalAttrs: {
+  pname = "lv2lint";
+  version = "0.16.2";
+
+  src = fetchFromSourcehut {
+    domain = "open-music-kontrollers.ch";
+    owner = "~hp";
+    repo = "lv2lint";
+    tag = finalAttrs.version;
+    hash = "sha256-NkzbKteLZ+P+Py+CMOYYipvu6psDslWnM1MAV1XB0TM=";
+  };
+
+  nativeBuildInputs = [
+    pkg-config
+    meson
+    ninja
+  ];
+
+  buildInputs = [
+    lv2
+    lilv
+    curl
+    elfutils
+    xorg.libX11
+  ];
+
+  mesonFlags = [
+    (lib.mesonEnable "online-tests" true)
+    (lib.mesonEnable "elf-tests" true)
+    (lib.mesonEnable "x11-tests" true)
+  ];
+
+  meta = {
+    description = "Check whether a given LV2 plugin is up to the specification";
+    homepage = "https://git.open-music-kontrollers.ch/~hp/lv2lint";
+    license = lib.licenses.artistic2;
+    maintainers = with lib.maintainers; [ magnetophon ];
+    platforms = lib.platforms.linux;
+    mainProgram = "lv2lint";
+  };
+})
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index e6a480fe9479..573509982a6f 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -11793,8 +11793,6 @@ with pkgs;
     steamSupport = false;
   };
 
-  lv2lint = callPackage ../applications/audio/lv2lint/default.nix { };
-
   lxi-tools = callPackage ../tools/networking/lxi-tools { };
   lxi-tools-gui = callPackage ../tools/networking/lxi-tools { withGui = true; };
 
