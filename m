From: =?utf-8?q?Daniel_=C8=98erb=C4=83nescu?= <daniel@serbanescu.dk>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] qt6.qtopcua: init at 6.12.0
Date: Tue, 10 Nov 2026 17:33:16 +0000
Message-ID: <586272.patch.fb0841bf576b@nixpkgs.nixlore.dev>
In-Reply-To: <586272@nixpkgs.nixlore.dev>
References: <586272@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/586272/commits/fb0841bf576b95569dfd1e69fd069bf841d7e0ad
X-GitHub-Login: dasj19
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Qt OPC UA is the Qt module for the OPC UA industrial communication
protocol. It is built with the bundled open62541 backend and
encryption support.

Assisted-by: Claude Code (Claude Opus 5.5)
---
 pkgs/development/libraries/qt-6/default.nix   |  1 +
 .../libraries/qt-6/modules/qtopcua.nix        | 32 +++++++++++++++++++
 2 files changed, 33 insertions(+)
 create mode 100644 pkgs/development/libraries/qt-6/modules/qtopcua.nix

diff --git a/pkgs/development/libraries/qt-6/default.nix b/pkgs/development/libraries/qt-6/default.nix
index 6f1489005a12..37f698d0af98 100644
--- a/pkgs/development/libraries/qt-6/default.nix
+++ b/pkgs/development/libraries/qt-6/default.nix
@@ -93,6 +93,7 @@ let
       };
       qtmqtt = callPackage ./modules/qtmqtt.nix { };
       qtnetworkauth = callPackage ./modules/qtnetworkauth.nix { };
+      qtopcua = callPackage ./modules/qtopcua.nix { };
       qtpositioning = callPackage ./modules/qtpositioning.nix { };
       qtsensors = callPackage ./modules/qtsensors.nix { };
       qtserialbus = callPackage ./modules/qtserialbus.nix { };
diff --git a/pkgs/development/libraries/qt-6/modules/qtopcua.nix b/pkgs/development/libraries/qt-6/modules/qtopcua.nix
new file mode 100644
index 000000000000..f665e2947288
--- /dev/null
+++ b/pkgs/development/libraries/qt-6/modules/qtopcua.nix
@@ -0,0 +1,32 @@
+{
+  qtModule,
+  fetchFromGitHub,
+  qtbase,
+  qtdeclarative,
+  openssl,
+}:
+
+qtModule rec {
+  pname = "qtopcua";
+  version = "6.12.0";
+
+  src = fetchFromGitHub {
+    owner = "qt";
+    repo = "qtopcua";
+    tag = "v${version}";
+    hash = "sha256-FgVsRVAoK31s2+lSgcMmAn2z58LtbLAtzEGxsooi1kE=";
+  };
+
+  buildInputs = [ openssl ];
+
+  propagatedBuildInputs = [
+    qtbase
+    qtdeclarative
+  ];
+
+  # Build the bundled open62541 backend with encryption support.
+  cmakeFlags = [
+    "-DINPUT_open62541=qt"
+    "-DFEATURE_open62541_security=ON"
+  ];
+}
