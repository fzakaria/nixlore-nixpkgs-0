From: "Kevin Amado" <kamadorueda@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 09/23] python3Packages.distro-info: fix updateScript
Date: Wed, 18 Nov 2026 17:49:06 +0000
Message-ID: <590011.patch.e9c471940f34@nixpkgs.nixlore.dev>
In-Reply-To: <590011@nixpkgs.nixlore.dev>
References: <590011@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/590011/commits/e9c471940f34500b844e9bb63d8e86bff7bf56a0
X-GitHub-Login: kamadorueda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The src is a fetchurl of a salsa.debian.org archive, so the default nix-update script finds no tags. Use gitUpdater with the repository URL and the debian/ tag prefix. Run against the real tags it picks 1.20, the current version. No derivation changes.

Assisted-by: Claude Code
---
 pkgs/development/python-modules/distro-info/default.nix | 7 +++++++
 1 file changed, 7 insertions(+)

diff --git a/pkgs/development/python-modules/distro-info/default.nix b/pkgs/development/python-modules/distro-info/default.nix
index dbb5549e12e5..4f6cbca7b421 100644
--- a/pkgs/development/python-modules/distro-info/default.nix
+++ b/pkgs/development/python-modules/distro-info/default.nix
@@ -2,6 +2,7 @@
   buildPythonPackage,
   distro-info-data,
   fetchurl,
+  gitUpdater,
   lib,
   setuptools,
   unittestCheckHook,
@@ -34,6 +35,12 @@ buildPythonPackage rec {
     rm distro_info_test/test_flake8.py distro_info_test/test_pylint.py
   '';
 
+  # The src is a fetchurl, so the default nix-update script cannot find the tags
+  passthru.updateScript = gitUpdater {
+    url = "https://salsa.debian.org/debian/distro-info.git";
+    rev-prefix = "debian/";
+  };
+
   meta = {
     description = "Information about Debian and Ubuntu releases";
     homepage = "https://salsa.debian.org/debian/distro-info";
