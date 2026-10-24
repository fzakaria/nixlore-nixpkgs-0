From: =?utf-8?q?Robert_Sch=C3=BCtz?= <nix@dotlambda.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] python3Packages.faust-cchardet: use libuchardet if it's new enough
Date: Sat, 24 Oct 2026 23:29:36 +0000
Message-ID: <578564.patch.ae65a4ca5b2a@nixpkgs.nixlore.dev>
In-Reply-To: <578564@nixpkgs.nixlore.dev>
References: <578564@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/578564/commits/ae65a4ca5b2aebb0d562d84fc68a19d693a213e7
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/faust-cchardet/default.nix      | 14 ++++++++++++++
 1 file changed, 14 insertions(+)

diff --git a/pkgs/development/python-modules/faust-cchardet/default.nix b/pkgs/development/python-modules/faust-cchardet/default.nix
index f71dac355827..72e494395f42 100644
--- a/pkgs/development/python-modules/faust-cchardet/default.nix
+++ b/pkgs/development/python-modules/faust-cchardet/default.nix
@@ -3,7 +3,9 @@
   buildPythonPackage,
   fetchFromGitHub,
   cython,
+  libuchardet,
   meson-python,
+  pkg-config,
   pytestCheckHook,
   python,
 }:
@@ -26,6 +28,18 @@ buildPythonPackage (finalAttrs: {
     meson-python
   ];
 
+  nativeBuildInputs = [
+    pkg-config
+  ];
+
+  mesonFlags = [
+    "-Dsystem-uchardet=auto"
+  ];
+
+  buildInputs = [
+    libuchardet
+  ];
+
   postFixup = ''
     # fake cchardet distinfo, so packages that depend on cchardet
     # accept it as a drop-in replacement
