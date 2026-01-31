From: "Aliaksandr" <grubian2@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 11/18] libkiwix: move to by-name
Date: Sat, 31 Jan 2026 21:26:44 +0000
Message-ID: <485734.patch.bee8301f287f@nixpkgs.nixlore.dev>
In-Reply-To: <485734@nixpkgs.nixlore.dev>
References: <485734@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/485734/commits/bee8301f287f7c2b0eebe488cb26f8f3887384e2
X-GitHub-Login: qweered
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/misc/kiwix/lib.nix | 74 ----------------------------
 pkgs/by-name/li/libkiwix/package.nix | 74 ++++++++++++++++++++++++++++
 pkgs/top-level/all-packages.nix      |  2 -
 3 files changed, 74 insertions(+), 76 deletions(-)
 delete mode 100644 pkgs/applications/misc/kiwix/lib.nix
 create mode 100644 pkgs/by-name/li/libkiwix/package.nix

diff --git a/pkgs/applications/misc/kiwix/lib.nix b/pkgs/applications/misc/kiwix/lib.nix
deleted file mode 100644
index d6f02713b208..000000000000
--- a/pkgs/applications/misc/kiwix/lib.nix
+++ /dev/null
@@ -1,74 +0,0 @@
-{
-  lib,
-  stdenv,
-  fetchFromGitHub,
-  nix-update-script,
-  meson,
-  ninja,
-  pkg-config,
-  python3,
-  curl,
-  icu,
-  libzim,
-  pugixml,
-  zlib,
-  libmicrohttpd,
-  mustache-hpp,
-  gtest,
-}:
-
-stdenv.mkDerivation (finalAttrs: {
-  pname = "libkiwix";
-  version = "14.0.0";
-
-  src = fetchFromGitHub {
-    owner = "kiwix";
-    repo = "libkiwix";
-    rev = finalAttrs.version;
-    hash = "sha256-QP23ZS0FJsMVtnWOofywaAPIU0GJ2L+hLP/x0LXMKiU=";
-  };
-
-  nativeBuildInputs = [
-    meson
-    ninja
-    pkg-config
-    python3
-  ];
-
-  buildInputs = [
-    icu
-    zlib
-    mustache-hpp
-  ];
-
-  propagatedBuildInputs = [
-    curl
-    libmicrohttpd
-    libzim
-    pugixml
-  ];
-
-  nativeCheckInputs = [
-    gtest
-  ];
-
-  doCheck = true;
-
-  postPatch = ''
-    patchShebangs scripts
-    substituteInPlace meson.build \
-        --replace-fail "libicu_dep = dependency('icu-i18n', static:static_deps)" \
-                       "libicu_dep = [dependency('icu-i18n', static:static_deps), dependency('icu-uc', static:static_deps)]"
-  '';
-
-  passthru.updateScript = nix-update-script { };
-
-  meta = {
-    description = "Common code base for all Kiwix ports";
-    homepage = "https://kiwix.org";
-    changelog = "https://github.com/kiwix/libkiwix/releases/tag/${finalAttrs.version}";
-    license = lib.licenses.gpl3Plus;
-    platforms = lib.platforms.linux;
-    maintainers = with lib.maintainers; [ colinsane ];
-  };
-})
diff --git a/pkgs/by-name/li/libkiwix/package.nix b/pkgs/by-name/li/libkiwix/package.nix
new file mode 100644
index 000000000000..d6f02713b208
--- /dev/null
+++ b/pkgs/by-name/li/libkiwix/package.nix
@@ -0,0 +1,74 @@
+{
+  lib,
+  stdenv,
+  fetchFromGitHub,
+  nix-update-script,
+  meson,
+  ninja,
+  pkg-config,
+  python3,
+  curl,
+  icu,
+  libzim,
+  pugixml,
+  zlib,
+  libmicrohttpd,
+  mustache-hpp,
+  gtest,
+}:
+
+stdenv.mkDerivation (finalAttrs: {
+  pname = "libkiwix";
+  version = "14.0.0";
+
+  src = fetchFromGitHub {
+    owner = "kiwix";
+    repo = "libkiwix";
+    rev = finalAttrs.version;
+    hash = "sha256-QP23ZS0FJsMVtnWOofywaAPIU0GJ2L+hLP/x0LXMKiU=";
+  };
+
+  nativeBuildInputs = [
+    meson
+    ninja
+    pkg-config
+    python3
+  ];
+
+  buildInputs = [
+    icu
+    zlib
+    mustache-hpp
+  ];
+
+  propagatedBuildInputs = [
+    curl
+    libmicrohttpd
+    libzim
+    pugixml
+  ];
+
+  nativeCheckInputs = [
+    gtest
+  ];
+
+  doCheck = true;
+
+  postPatch = ''
+    patchShebangs scripts
+    substituteInPlace meson.build \
+        --replace-fail "libicu_dep = dependency('icu-i18n', static:static_deps)" \
+                       "libicu_dep = [dependency('icu-i18n', static:static_deps), dependency('icu-uc', static:static_deps)]"
+  '';
+
+  passthru.updateScript = nix-update-script { };
+
+  meta = {
+    description = "Common code base for all Kiwix ports";
+    homepage = "https://kiwix.org";
+    changelog = "https://github.com/kiwix/libkiwix/releases/tag/${finalAttrs.version}";
+    license = lib.licenses.gpl3Plus;
+    platforms = lib.platforms.linux;
+    maintainers = with lib.maintainers; [ colinsane ];
+  };
+})
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 53ae75068c91..f9afcb53fceb 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -10358,8 +10358,6 @@ with pkgs;
 
   lenovo-legion = qt6Packages.callPackage ../os-specific/linux/lenovo-legion/app.nix { };
 
-  libkiwix = callPackage ../applications/misc/kiwix/lib.nix { };
-
   libreoffice-bin = callPackage ../applications/office/libreoffice/darwin { };
 
   libreoffice = hiPrio libreoffice-still;
