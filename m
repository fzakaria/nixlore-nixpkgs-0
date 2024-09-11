From: "Yaroslav Bolyukin" <iam@lach.pw>
To: nixpkgs@nixlore.dev
Subject: [PATCH 06/33] qubes-manager: init at 4.2.9-1
Date: Wed, 11 Sep 2024 15:55:33 +0000
Message-ID: <341215.patch.cfd59ac51ba2@nixpkgs.nixlore.dev>
In-Reply-To: <341215@nixpkgs.nixlore.dev>
References: <341215@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/341215/commits/cfd59ac51ba22df6d70aee8b7cf909cec95dc976
X-GitHub-Login: CertainLach
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/qu/qubes-manager/package.nix | 52 +++++++++++++++++++++++
 1 file changed, 52 insertions(+)
 create mode 100644 pkgs/by-name/qu/qubes-manager/package.nix

diff --git a/pkgs/by-name/qu/qubes-manager/package.nix b/pkgs/by-name/qu/qubes-manager/package.nix
new file mode 100644
index 000000000000..c218e58acc9c
--- /dev/null
+++ b/pkgs/by-name/qu/qubes-manager/package.nix
@@ -0,0 +1,52 @@
+{
+  stdenv,
+  fetchFromGitHub,
+  python3,
+  qt5,
+}: let
+  inherit (python3.pkgs) buildPythonApplication pyqt5 setuptools qubes-core-admin-client qasync pyaml lxml;
+
+  version = "4.3.4-1";
+
+  src = fetchFromGitHub {
+    owner = "QubesOS";
+    repo = "qubes-manager";
+    rev = "refs/tags/v${version}";
+    hash = "sha256-XcegcVjyb1JoXFFIX5Sj/QlZAn1H4bONwPpX/Yd+Njc=";
+  };
+in
+
+  buildPythonApplication {
+    inherit version src;
+    pname = "qubes-manager";
+
+    nativeBuildInputs = [
+      setuptools
+      pyqt5
+      qt5.qttools
+      qt5.wrapQtAppsHook
+    ];
+
+    dependencies = [
+      pyqt5
+      qubes-core-admin-client
+      qasync
+      pyaml
+      lxml
+    ];
+
+    preBuild = ''
+      make ui res translations python $makeFlags
+    '';
+
+    installTargets = ["python_install"];
+
+    postInstall = ''
+      make install $makeFlags
+      mv $out/usr/* $out
+      rm -d $out/usr
+    '';
+
+    makeFlags = ["DESTDIR=$(out)" "LRELEASE_QT5=lrelease"];
+    pythonImportsCheck = ["qubesmanager"];
+  }
