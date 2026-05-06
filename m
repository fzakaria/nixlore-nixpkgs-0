From: "Marie Ramlow" <me@nycode.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/5] kdePackages.signon-ui: init at 0.17-unstable-2023-10-16
Date: Wed, 06 May 2026 15:50:20 +0000
Message-ID: <517355.patch.4d251d13fbc7@nixpkgs.nixlore.dev>
In-Reply-To: <517355@nixpkgs.nixlore.dev>
References: <517355@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/517355/commits/4d251d13fbc78e5b81633fcb02486672dd37ee59
X-GitHub-Login: StarGate01
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/kde/default.nix                       |  1 +
 pkgs/kde/third-party/signon-ui/default.nix | 51 ++++++++++++++++++++++
 2 files changed, 52 insertions(+)
 create mode 100644 pkgs/kde/third-party/signon-ui/default.nix

diff --git a/pkgs/kde/default.nix b/pkgs/kde/default.nix
index f0c4681dc6d2..ba4cf9c92b24 100644
--- a/pkgs/kde/default.nix
+++ b/pkgs/kde/default.nix
@@ -96,6 +96,7 @@ let
         krohnkite = self.callPackage ./third-party/krohnkite { };
         kzones = self.callPackage ./third-party/kzones { };
         signon-plugin-oauth2 = self.callPackage ./third-party/signon-plugin-oauth2 { };
+        signon-ui = self.callPackage ./third-party/signon-ui { };
         wallpaper-engine-plugin = self.callPackage ./third-party/wallpaper-engine-plugin { };
       }
     );
diff --git a/pkgs/kde/third-party/signon-ui/default.nix b/pkgs/kde/third-party/signon-ui/default.nix
new file mode 100644
index 000000000000..ee627395e37e
--- /dev/null
+++ b/pkgs/kde/third-party/signon-ui/default.nix
@@ -0,0 +1,51 @@
+{
+  lib,
+  stdenv,
+  fetchFromGitLab,
+  qmake,
+  qtbase,
+  qtdeclarative,
+  qtwebengine,
+  wrapQtAppsHook,
+  signond,
+  pkg-config,
+  libnotify,
+  accounts-qt,
+}:
+
+stdenv.mkDerivation {
+  pname = "signon-ui";
+  version = "0.17-unstable-2023-10-16";
+
+  src = fetchFromGitLab {
+    owner = "accounts-sso";
+    repo = "signon-ui";
+    rev = "eef943f0edf3beee8ecb85d4a9dae3656002fc24";
+    hash = "sha256-L37nypdrfg3ZGZE4uGtFoJlzNbFgTVgA36zCgzvzk6E=";
+  };
+
+  nativeBuildInputs = [
+    qmake
+    wrapQtAppsHook
+    pkg-config
+  ];
+
+  buildInputs = [
+    qtbase
+    qtdeclarative
+    qtwebengine
+    signond
+    libnotify
+    accounts-qt
+  ];
+
+  qmakeFlags = [ "SUBDIRS=src" ];
+
+  meta = {
+    homepage = "https://gitlab.com/accounts-sso/signon-ui";
+    description = "UI component responsible for handling the user interactions which can happen during the login process of an online account";
+    license = lib.licenses.gpl3Only;
+    maintainers = with lib.maintainers; [ marie ];
+    platforms = lib.platforms.linux;
+  };
+}
