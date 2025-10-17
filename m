From: "Lan Tian" <xuyh0120@outlook.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] qtwebapp: init at 1.9.0
Date: Fri, 17 Oct 2025 05:51:34 +0000
Message-ID: <452830.patch.a2b66779c073@nixpkgs.nixlore.dev>
In-Reply-To: <452830@nixpkgs.nixlore.dev>
References: <452830@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/452830/commits/a2b66779c0739d0709aff31fda8f3f08d10d5c5b
X-GitHub-Login: xddxdd
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/qt/qtwebapp/package.nix | 47 ++++++++++++++++++++++++++++
 1 file changed, 47 insertions(+)
 create mode 100644 pkgs/by-name/qt/qtwebapp/package.nix

diff --git a/pkgs/by-name/qt/qtwebapp/package.nix b/pkgs/by-name/qt/qtwebapp/package.nix
new file mode 100644
index 000000000000..753e498e2f87
--- /dev/null
+++ b/pkgs/by-name/qt/qtwebapp/package.nix
@@ -0,0 +1,47 @@
+{
+  fetchFromGitHub,
+  stdenv,
+  lib,
+  qt6,
+  ...
+}:
+stdenv.mkDerivation (finalAttrs: {
+  pname = "qtwebapp";
+  version = "1.9.0";
+  src = fetchFromGitHub {
+    owner = "fffaraz";
+    repo = "QtWebApp";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-L6/M8klo7bDKKwKC2tCc9IqN0nYy+x2c5Es51LHD7z4=";
+  };
+
+  sourceRoot = "source/QtWebApp";
+
+  postPatch = ''
+    cat >>QtWebApp.pro <<EOF
+    unix {
+      target.path += $out/lib
+      INSTALLS += target
+    }
+    EOF
+  '';
+
+  nativeBuildInputs = [
+    qt6.qmake
+    qt6.wrapQtAppsHook
+  ];
+
+  buildInputs = [
+    qt6.qtbase
+    qt6.qt5compat
+  ];
+
+  qmakeFlags = [ "QtWebApp.pro" ];
+
+  meta = {
+    maintainers = with lib.maintainers; [ xddxdd ];
+    description = "HTTP server library in C++, inspired by Java Servlets";
+    homepage = "https://stefanfrings.de/qtwebapp/index-en.html";
+    license = lib.licenses.lgpl3Plus;
+  };
+})
