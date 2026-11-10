From: "Kevin Amado" <kamadorueda@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 15/21] python3Packages.molbar: fix updateScript
Date: Tue, 10 Nov 2026 05:35:20 +0000
Message-ID: <585926.patch.7dc7ddb77724@nixpkgs.nixlore.dev>
In-Reply-To: <585926@nixpkgs.nixlore.dev>
References: <585926@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/585926/commits/7dc7ddb77724c83e0e6f36e16a814c0f31c6512a
X-GitHub-Login: kamadorueda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: Claude Code
---
 pkgs/development/python-modules/molbar/default.nix | 6 ++++++
 1 file changed, 6 insertions(+)

diff --git a/pkgs/development/python-modules/molbar/default.nix b/pkgs/development/python-modules/molbar/default.nix
index b50d45d60f43..fe4f235a31b9 100644
--- a/pkgs/development/python-modules/molbar/default.nix
+++ b/pkgs/development/python-modules/molbar/default.nix
@@ -3,6 +3,7 @@
   lib,
   gfortran,
   fetchgit,
+  gitUpdater,
   cmake,
   ninja,
   networkx,
@@ -62,6 +63,11 @@ buildPythonPackage rec {
 
   doCheck = false; # Doesn't find the fortran libs before installation
 
+  passthru.updateScript = gitUpdater {
+    rev-prefix = "release_v";
+    ignoredVersions = "rc";
+  };
+
   meta = {
     description = "Unique molecular identifiers for molecular barcoding";
     homepage = "https://git.rwth-aachen.de/bannwarthlab/molbar";
