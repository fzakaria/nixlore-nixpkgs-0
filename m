From: "OPNA2608" <opna2608@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 07/11] python3Packages.highctidh: Switch to gitUpdater
Date: Sat, 20 Sep 2025 19:27:14 +0000
Message-ID: <444745.patch.e158a17e4afe@nixpkgs.nixlore.dev>
In-Reply-To: <444745@nixpkgs.nixlore.dev>
References: <444745@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/444745/commits/e158a17e4afe6eb86de46ffd1518410ee6c19283
X-GitHub-Login: OPNA2608
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Because nix-update tries to do a downgrade.
---
 pkgs/development/python-modules/highctidh/default.nix | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/pkgs/development/python-modules/highctidh/default.nix b/pkgs/development/python-modules/highctidh/default.nix
index 446681574df6..e93de00b4c3a 100644
--- a/pkgs/development/python-modules/highctidh/default.nix
+++ b/pkgs/development/python-modules/highctidh/default.nix
@@ -4,6 +4,7 @@
   setuptools,
   pytestCheckHook,
   fetchFromGitea,
+  gitUpdater,
 }:
 buildPythonPackage rec {
   pname = "highctidh";
@@ -32,6 +33,10 @@ buildPythonPackage rec {
     "highctidh"
   ];
 
+  passthru.updateScript = gitUpdater {
+    rev-prefix = "v";
+  };
+
   meta = {
     description = "Fork of high-ctidh as as a portable shared library with Python bindings";
     homepage = "https://codeberg.org/vula/highctidh";
