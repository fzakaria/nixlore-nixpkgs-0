From: "Grimmauld" <Grimmauld@grimmauld.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] python3Packages.pyqt6: fix for qt 6.12
Date: Fri, 16 Oct 2026 16:01:57 +0000
Message-ID: <574890.patch.aa3589b2a18d@nixpkgs.nixlore.dev>
In-Reply-To: <574890@nixpkgs.nixlore.dev>
References: <574890@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/574890/commits/aa3589b2a18db6470feb471158b06624f05d6da9
X-GitHub-Login: GrimmTheShrimp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/pyqt/6.x.nix | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/pkgs/development/python-modules/pyqt/6.x.nix b/pkgs/development/python-modules/pyqt/6.x.nix
index da2f0a18ccef..00e6eb513aae 100644
--- a/pkgs/development/python-modules/pyqt/6.x.nix
+++ b/pkgs/development/python-modules/pyqt/6.x.nix
@@ -3,6 +3,7 @@
   stdenv,
   buildPythonPackage,
   fetchPypi,
+  fetchpatch,
   pkg-config,
   dbus,
   lndir,
@@ -41,6 +42,10 @@ buildPythonPackage (finalAttrs: {
     ./pyqt6-fix-dbus-mainloop-support.patch
     # confirm license when installing via pyqt6_sip
     ./pyqt5-confirm-license.patch
+    (fetchpatch {
+      url = "https://gitlab.archlinux.org/archlinux/packaging/packages/pyqt6/-/raw/29d72ada23513ab0ece1b9980059c39f677e5d32/qt-6.12.patch";
+      hash = "sha256-ZOFmSeS1bDUZjsqo3ENPXRvvt/6aI+ePSiZoqh9vnTk=";
+    })
   ];
 
   build-system = [
