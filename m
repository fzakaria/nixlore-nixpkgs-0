From: "magicquark" <198001825+magicquark@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 11/17] selectdefaultapplication: migrate to pkgs/by-name
Date: Wed, 29 Oct 2025 03:12:07 +0000
Message-ID: <456661.patch.c2fe9c63a8a7@nixpkgs.nixlore.dev>
In-Reply-To: <456661@nixpkgs.nixlore.dev>
References: <456661@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/456661/commits/c2fe9c63a8a783c1da7becf8165e9cf31c919c88
X-GitHub-Login: magicquark
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../misc/selectdefaultapplication/default.nix | 47 -------------------
 .../se/selectdefaultapplication/package.nix   | 45 ++++++++++++++++++
 pkgs/top-level/all-packages.nix               |  2 -
 3 files changed, 45 insertions(+), 49 deletions(-)
 delete mode 100644 pkgs/applications/misc/selectdefaultapplication/default.nix
 create mode 100644 pkgs/by-name/se/selectdefaultapplication/package.nix

diff --git a/pkgs/applications/misc/selectdefaultapplication/default.nix b/pkgs/applications/misc/selectdefaultapplication/default.nix
deleted file mode 100644
index 46868edc6fe6..000000000000
--- a/pkgs/applications/misc/selectdefaultapplication/default.nix
+++ /dev/null
@@ -1,47 +0,0 @@
-{
-  stdenv,
-  lib,
-  fetchFromGitHub,
-  qmake,
-  qtbase,
-  wrapQtAppsHook,
-}:
-
-stdenv.mkDerivation {
-  pname = "selectdefaultapplication";
-  version = "unstable-2021-08-12";
-
-  src = fetchFromGitHub {
-    owner = "sandsmark";
-    repo = "selectdefaultapplication";
-    rev = "c752df6ba8caceeef54bcf6527f1bccc2ca8202a";
-    sha256 = "C/70xpt6RoQNIlAjSJhOCyheolK4Xp6RiSZmeqMP4fw=";
-  };
-
-  nativeBuildInputs = [
-    qmake
-    wrapQtAppsHook
-  ];
-  buildInputs = [ qtbase ];
-
-  installPhase = ''
-    runHook preInstall
-
-    mkdir -p $out/bin
-    cp selectdefaultapplication $out/bin
-
-    install -Dm644 -t "$out/share/applications" selectdefaultapplication.desktop
-    install -Dm644 -t "$out/share/icons/hicolor/48x48/apps" selectdefaultapplication.png
-
-    runHook postInstall
-  '';
-
-  meta = with lib; {
-    description = "Very simple application that lets you define default applications on Linux in a sane way";
-    mainProgram = "selectdefaultapplication";
-    homepage = "https://github.com/sandsmark/selectdefaultapplication";
-    maintainers = with maintainers; [ nsnelson ];
-    license = licenses.gpl2;
-    platforms = platforms.linux;
-  };
-}
diff --git a/pkgs/by-name/se/selectdefaultapplication/package.nix b/pkgs/by-name/se/selectdefaultapplication/package.nix
new file mode 100644
index 000000000000..8670d4949d2c
--- /dev/null
+++ b/pkgs/by-name/se/selectdefaultapplication/package.nix
@@ -0,0 +1,45 @@
+{
+  stdenv,
+  lib,
+  fetchFromGitHub,
+  libsForQt5,
+}:
+
+stdenv.mkDerivation {
+  pname = "selectdefaultapplication";
+  version = "unstable-2021-08-12";
+
+  src = fetchFromGitHub {
+    owner = "sandsmark";
+    repo = "selectdefaultapplication";
+    rev = "c752df6ba8caceeef54bcf6527f1bccc2ca8202a";
+    sha256 = "C/70xpt6RoQNIlAjSJhOCyheolK4Xp6RiSZmeqMP4fw=";
+  };
+
+  nativeBuildInputs = [
+    libsForQt5.qmake
+    libsForQt5.wrapQtAppsHook
+  ];
+  buildInputs = [ libsForQt5.qtbase ];
+
+  installPhase = ''
+    runHook preInstall
+
+    mkdir -p $out/bin
+    cp selectdefaultapplication $out/bin
+
+    install -Dm644 -t "$out/share/applications" selectdefaultapplication.desktop
+    install -Dm644 -t "$out/share/icons/hicolor/48x48/apps" selectdefaultapplication.png
+
+    runHook postInstall
+  '';
+
+  meta = with lib; {
+    description = "Very simple application that lets you define default applications on Linux in a sane way";
+    mainProgram = "selectdefaultapplication";
+    homepage = "https://github.com/sandsmark/selectdefaultapplication";
+    maintainers = with maintainers; [ nsnelson ];
+    license = licenses.gpl2;
+    platforms = platforms.linux;
+  };
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index db18aee81b21..fcdf19681d64 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -3954,8 +3954,6 @@ with pkgs;
 
   segger-jlink-headless = callPackage ../by-name/se/segger-jlink/package.nix { headless = true; };
 
-  selectdefaultapplication = libsForQt5.callPackage ../applications/misc/selectdefaultapplication { };
-
   semgrep = python3.pkgs.toPythonApplication python3.pkgs.semgrep;
   inherit (semgrep.passthru) semgrep-core;
 
