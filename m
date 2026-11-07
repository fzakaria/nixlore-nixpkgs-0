From: "Ben Siraphob" <bensiraphob@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.pyqt6: fix QtCore import with Qt 6.12 on Darwin
Date: Sat, 07 Nov 2026 19:34:22 +0000
Message-ID: <584657.patch.90b113326f86@nixpkgs.nixlore.dev>
In-Reply-To: <584657@nixpkgs.nixlore.dev>
References: <584657@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/584657/commits/90b113326f867718e5bc75ca2474b8bfc8a5d131
X-GitHub-Login: siraben
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: Pi (gpt-6.1-sol)
---
 pkgs/development/python-modules/pyqt/6.x.nix | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/pkgs/development/python-modules/pyqt/6.x.nix b/pkgs/development/python-modules/pyqt/6.x.nix
index 00e6eb513aae..ece0e0039e24 100644
--- a/pkgs/development/python-modules/pyqt/6.x.nix
+++ b/pkgs/development/python-modules/pyqt/6.x.nix
@@ -68,6 +68,9 @@ buildPythonPackage (finalAttrs: {
 
     substituteInPlace pyproject.toml \
       --replace-fail 'version = "${finalAttrs.version}"' 'version = "${lib.versions.pad 3 finalAttrs.version}"'
+
+    substituteInPlace qpy/QtCore/qpycore_qrangemodel.h \
+      --replace-fail '#include <qglobal.h>' '#include <QtCore/qglobal.h>'
   '';
 
   enableParallelBuilding = true;
