From: "Doron Behar" <doron.behar@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] python3.pkgs.pyqt6: use fetchPypi
Date: Tue, 28 Apr 2026 08:12:06 +0000
Message-ID: <514351.patch.ee4a8675f424@nixpkgs.nixlore.dev>
In-Reply-To: <514351@nixpkgs.nixlore.dev>
References: <514351@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/514351/commits/ee4a8675f4248d194eddbff4ea593fd82929551e
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The 6.9.0 version was bumped in Nixpkgs - in
8f29c5ebda887457a5bf15fbeb5b735cf4133255, 2 days before upstream
uploaded the tarball to pypi.org. Also, they changed the project name to
all lower case.
---
 pkgs/development/python-modules/pyqt/6.x.nix | 14 +++++---------
 1 file changed, 5 insertions(+), 9 deletions(-)

diff --git a/pkgs/development/python-modules/pyqt/6.x.nix b/pkgs/development/python-modules/pyqt/6.x.nix
index 4fabf245e520..8688c4516b88 100644
--- a/pkgs/development/python-modules/pyqt/6.x.nix
+++ b/pkgs/development/python-modules/pyqt/6.x.nix
@@ -2,7 +2,7 @@
   lib,
   stdenv,
   buildPythonPackage,
-  fetchzip,
+  fetchPypi,
   pkg-config,
   dbus,
   lndir,
@@ -29,14 +29,10 @@ buildPythonPackage (finalAttrs: {
   version = "6.9.0";
   pyproject = true;
 
-  # It looks like a stable release, but is it? Who knows.
-  # It's not on PyPI proper yet, at least, and the current
-  # actually-released version does not build with Qt 6.9,
-  # so we kinda have to use it.
-  # "ffs smdh fam" - K900
-  src = fetchzip {
-    url = "https://web.archive.org/web/20250406083944/https://www.riverbankcomputing.com/pypi/packages/PyQt6/pyqt6-6.9.0.tar.gz";
-    hash = "sha256-UZSbz6MqdNtl2r4N8uvgNjQ+28KCzNFb5yFqPcooT5E=";
+  src = fetchPypi {
+    pname = "pyqt6";
+    inherit (finalAttrs) version;
+    hash = "sha256-ao/4480YMRu32Tf310HnhwQK5/9HznUcKKlMXN3BtOY=";
   };
 
   patches = [
