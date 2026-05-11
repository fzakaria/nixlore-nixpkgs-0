From: "Guy Chronister" <guychronister@outlook.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 41/43] nitrokey-app2: migrate to by-name
Date: Mon, 11 May 2026 22:16:06 +0000
Message-ID: <519173.patch.f2c4340d3295@nixpkgs.nixlore.dev>
In-Reply-To: <519173@nixpkgs.nixlore.dev>
References: <519173@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/519173/commits/f2c4340d32959707b92e5b20d087df95a74e2648
X-GitHub-Login: guylamar2006
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ni/nitrokey-app2/package.nix     | 81 +++++++++++++++++
 pkgs/tools/security/nitrokey-app2/default.nix | 86 -------------------
 pkgs/top-level/all-packages.nix               |  2 -
 3 files changed, 81 insertions(+), 88 deletions(-)
 create mode 100644 pkgs/by-name/ni/nitrokey-app2/package.nix
 delete mode 100644 pkgs/tools/security/nitrokey-app2/default.nix

diff --git a/pkgs/by-name/ni/nitrokey-app2/package.nix b/pkgs/by-name/ni/nitrokey-app2/package.nix
new file mode 100644
index 000000000000..e30e53e6a417
--- /dev/null
+++ b/pkgs/by-name/ni/nitrokey-app2/package.nix
@@ -0,0 +1,81 @@
+{
+  lib,
+  stdenv,
+  python3Packages,
+  fetchFromGitHub,
+  qt6,
+}:
+
+let
+  inherit (qt6)
+    wrapQtAppsHook
+    qtbase
+    qtwayland
+    qtsvg
+    ;
+in
+
+python3Packages.buildPythonApplication rec {
+  pname = "nitrokey-app2";
+  version = "2.5.2";
+  pyproject = true;
+
+  src = fetchFromGitHub {
+    owner = "Nitrokey";
+    repo = "nitrokey-app2";
+    tag = "v${version}";
+    hash = "sha256-HkGdu8A8xpZheO+2NcKkTPXZGln28CnhRQzdpwRUlRE=";
+  };
+
+  nativeBuildInputs = [
+    wrapQtAppsHook
+  ];
+
+  buildInputs = [
+    qtbase
+  ]
+  ++ lib.optionals stdenv.hostPlatform.isLinux [
+    qtwayland
+    qtsvg
+  ];
+
+  build-system = [
+    python3Packages.poetry-core
+  ];
+
+  dependencies = [
+    python3Packages.fido2
+    python3Packages.nitrokey
+    python3Packages.pyside6
+    python3Packages.usb-monitor
+  ];
+
+  pythonRelaxDeps = [ "nitrokey" ];
+
+  pythonImportsCheck = [
+    "nitrokeyapp"
+  ];
+
+  postInstall = ''
+    install -Dm755 meta/com.nitrokey.nitrokey-app2.desktop $out/share/applications/com.nitrokey.nitrokey-app2.desktop
+    install -Dm755 meta/nk-app2.png $out/share/icons/hicolor/128x128/apps/com.nitrokey.nitrokey-app2.png
+  '';
+
+  # wrapQtApps only wrapps binary files and normally skips python programs.
+  # Manually pass the qtWrapperArgs from wrapQtAppsHook to wrap python programs.
+  preFixup = ''
+    makeWrapperArgs+=("''${qtWrapperArgs[@]}")
+  '';
+
+  meta = {
+    description = "This application allows to manage Nitrokey 3 devices";
+    homepage = "https://github.com/Nitrokey/nitrokey-app2";
+    changelog = "https://github.com/Nitrokey/nitrokey-app2/releases/tag/${src.tag}";
+    license = lib.licenses.asl20;
+    maintainers = with lib.maintainers; [
+      _999eagle
+      panicgh
+    ];
+    mainProgram = "nitrokeyapp";
+  };
+}
diff --git a/pkgs/tools/security/nitrokey-app2/default.nix b/pkgs/tools/security/nitrokey-app2/default.nix
deleted file mode 100644
index a7942093436a..000000000000
--- a/pkgs/tools/security/nitrokey-app2/default.nix
+++ /dev/null
@@ -1,86 +0,0 @@
-{
-  lib,
-  stdenv,
-  buildPythonApplication,
-  fetchFromGitHub,
-  poetry-core,
-  fido2,
-  nitrokey,
-  pyside6,
-  usb-monitor,
-  qt6,
-}:
-
-let
-  inherit (qt6)
-    wrapQtAppsHook
-    qtbase
-    qtwayland
-    qtsvg
-    ;
-in
-
-buildPythonApplication rec {
-  pname = "nitrokey-app2";
-  version = "2.5.2";
-  pyproject = true;
-
-  src = fetchFromGitHub {
-    owner = "Nitrokey";
-    repo = "nitrokey-app2";
-    tag = "v${version}";
-    hash = "sha256-HkGdu8A8xpZheO+2NcKkTPXZGln28CnhRQzdpwRUlRE=";
-  };
-
-  nativeBuildInputs = [
-    wrapQtAppsHook
-  ];
-
-  buildInputs = [
-    qtbase
-  ]
-  ++ lib.optionals stdenv.hostPlatform.isLinux [
-    qtwayland
-    qtsvg
-  ];
-
-  build-system = [
-    poetry-core
-  ];
-
-  dependencies = [
-    fido2
-    nitrokey
-    pyside6
-    usb-monitor
-  ];
-
-  pythonRelaxDeps = [ "nitrokey" ];
-
-  pythonImportsCheck = [
-    "nitrokeyapp"
-  ];
-
-  postInstall = ''
-    install -Dm755 meta/com.nitrokey.nitrokey-app2.desktop $out/share/applications/com.nitrokey.nitrokey-app2.desktop
-    install -Dm755 meta/nk-app2.png $out/share/icons/hicolor/128x128/apps/com.nitrokey.nitrokey-app2.png
-  '';
-
-  # wrapQtApps only wrapps binary files and normally skips python programs.
-  # Manually pass the qtWrapperArgs from wrapQtAppsHook to wrap python programs.
-  preFixup = ''
-    makeWrapperArgs+=("''${qtWrapperArgs[@]}")
-  '';
-
-  meta = {
-    description = "This application allows to manage Nitrokey 3 devices";
-    homepage = "https://github.com/Nitrokey/nitrokey-app2";
-    changelog = "https://github.com/Nitrokey/nitrokey-app2/releases/tag/${src.tag}";
-    license = lib.licenses.asl20;
-    maintainers = with lib.maintainers; [
-      _999eagle
-      panicgh
-    ];
-    mainProgram = "nitrokeyapp";
-  };
-}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 3af7972025ce..a55eb7106b96 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -11845,8 +11845,6 @@ with pkgs;
 
   nitrokey-app = libsForQt5.callPackage ../tools/security/nitrokey-app { };
 
-  nitrokey-app2 = python3Packages.callPackage ../tools/security/nitrokey-app2 { };
-
   hy = with python3Packages; toPythonApplication hy;
 
   ghc-standalone-archive =
