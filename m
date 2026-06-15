From: "TomaSajt" <62384384+TomaSajt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 36/38] nitrokey-app2: migrate to by-name
Date: Mon, 15 Jun 2026 15:53:12 +0000
Message-ID: <532002.patch.742fda875ef2@nixpkgs.nixlore.dev>
In-Reply-To: <532002@nixpkgs.nixlore.dev>
References: <532002@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/532002/commits/742fda875ef24cee98a4cd878eeba634e819c263
X-GitHub-Login: TomaSajt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 90e651958e773155b329c0460be6dd12b8ffbe5b)
---
 pkgs/by-name/ni/nitrokey-app2/package.nix     | 81 +++++++++++++++++++
 pkgs/tools/security/nitrokey-app2/default.nix | 81 -------------------
 pkgs/top-level/all-packages.nix               |  2 -
 3 files changed, 81 insertions(+), 83 deletions(-)
 create mode 100644 pkgs/by-name/ni/nitrokey-app2/package.nix
 delete mode 100644 pkgs/tools/security/nitrokey-app2/default.nix

diff --git a/pkgs/by-name/ni/nitrokey-app2/package.nix b/pkgs/by-name/ni/nitrokey-app2/package.nix
new file mode 100644
index 000000000000..6dc5284cfe4b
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
+  build-system = with python3Packages; [
+    poetry-core
+  ];
+
+  dependencies = with python3Packages; [
+    fido2
+    nitrokey
+    pyside6
+    usb-monitor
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
index 6dc5284cfe4b..000000000000
--- a/pkgs/tools/security/nitrokey-app2/default.nix
+++ /dev/null
@@ -1,81 +0,0 @@
-{
-  lib,
-  stdenv,
-  python3Packages,
-  fetchFromGitHub,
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
-python3Packages.buildPythonApplication rec {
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
-  build-system = with python3Packages; [
-    poetry-core
-  ];
-
-  dependencies = with python3Packages; [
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
index 26dbcdd209ed..6a8c366cfcaa 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -11584,8 +11584,6 @@ with pkgs;
 
   torcs-without-data = callPackage ../by-name/to/torcs/without-data.nix { };
 
-  nitrokey-app2 = callPackage ../tools/security/nitrokey-app2 { };
-
   hy = with python3Packages; toPythonApplication hy;
 
   ghc-standalone-archive =
