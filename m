From: "Marie Ramlow" <me@nycode.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/5] kdePackages.signon-plugin-oauth2: init at 0.25-unstable-2023-10-15
Date: Wed, 06 May 2026 15:50:19 +0000
Message-ID: <517355.patch.9722e89abf46@nixpkgs.nixlore.dev>
In-Reply-To: <517355@nixpkgs.nixlore.dev>
References: <517355@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/517355/commits/9722e89abf46481154d9683405354a362fbfbcd9
X-GitHub-Login: StarGate01
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/kde/default.nix                          |  1 +
 .../signon-plugin-oauth2/default.nix          | 51 +++++++++++++++++++
 2 files changed, 52 insertions(+)
 create mode 100644 pkgs/kde/third-party/signon-plugin-oauth2/default.nix

diff --git a/pkgs/kde/default.nix b/pkgs/kde/default.nix
index a453b9cf8cd8..f0c4681dc6d2 100644
--- a/pkgs/kde/default.nix
+++ b/pkgs/kde/default.nix
@@ -95,6 +95,7 @@ let
         koi = self.callPackage ./third-party/koi { };
         krohnkite = self.callPackage ./third-party/krohnkite { };
         kzones = self.callPackage ./third-party/kzones { };
+        signon-plugin-oauth2 = self.callPackage ./third-party/signon-plugin-oauth2 { };
         wallpaper-engine-plugin = self.callPackage ./third-party/wallpaper-engine-plugin { };
       }
     );
diff --git a/pkgs/kde/third-party/signon-plugin-oauth2/default.nix b/pkgs/kde/third-party/signon-plugin-oauth2/default.nix
new file mode 100644
index 000000000000..23d6e86fc325
--- /dev/null
+++ b/pkgs/kde/third-party/signon-plugin-oauth2/default.nix
@@ -0,0 +1,51 @@
+{
+  lib,
+  stdenv,
+  fetchFromGitLab,
+  qtbase,
+  signond,
+  wrapQtAppsHook,
+  pkg-config,
+  qmake,
+}:
+
+stdenv.mkDerivation {
+  pname = "signon-plugin-oauth2";
+  version = "0.25-unstable-2023-10-15";
+
+  src = fetchFromGitLab {
+    owner = "accounts-sso";
+    repo = "signon-plugin-oauth2";
+    # See MR: https://gitlab.com/accounts-sso/signon-plugin-oauth2/-/merge_requests/28
+    rev = "fab698862466994a8fdc9aa335c87b4f05430ce6";
+    hash = "sha256-KCBLaqQdBkb6KfVKMmFSLOiXx3rUiEmK41Bc3mi86Ls=";
+  };
+
+  postPatch = ''
+    echo 'INSTALLS =' >>tests/tests.pro
+    echo 'INSTALLS =' >>example/example.pro
+  '';
+
+  buildInputs = [
+    qtbase
+    signond
+  ];
+
+  nativeBuildInputs = [
+    wrapQtAppsHook
+    pkg-config
+    qmake
+  ];
+
+  qmakeFlags = [
+    "SIGNON_PLUGINS_DIR=${placeholder "out"}/lib/signond"
+  ];
+
+  meta = {
+    homepage = "https://gitlab.com/accounts-sso/signon-plugin-oauth2";
+    description = "Signond plugin which handles OAuth authentication";
+    license = lib.licenses.lgpl21Only;
+    maintainers = with lib.maintainers; [ marie ];
+    platforms = lib.platforms.linux;
+  };
+}
