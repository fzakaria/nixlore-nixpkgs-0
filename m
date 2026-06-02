From: "Timo Gottszky" <timogottszky+git@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] python3Packages.btrfsutil: migrate to pyproject
Date: Tue, 02 Jun 2026 09:36:27 +0000
Message-ID: <527068.patch.fa768397acb5@nixpkgs.nixlore.dev>
In-Reply-To: <527068@nixpkgs.nixlore.dev>
References: <527068@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/527068/commits/fa768397acb50d570b801394843f52f299895f04
X-GitHub-Login: Ambossmann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/btrfsutil/default.nix | 6 +++++-
 1 file changed, 5 insertions(+), 1 deletion(-)

diff --git a/pkgs/development/python-modules/btrfsutil/default.nix b/pkgs/development/python-modules/btrfsutil/default.nix
index 753ce5be3759..439c7a826bdb 100644
--- a/pkgs/development/python-modules/btrfsutil/default.nix
+++ b/pkgs/development/python-modules/btrfsutil/default.nix
@@ -1,6 +1,7 @@
 {
   lib,
   buildPythonPackage,
+  setuptools,
   btrfs-progs,
   autoreconfHook,
   pkg-config,
@@ -11,8 +12,11 @@
 buildPythonPackage {
   pname = "btrfsutil";
   inherit (btrfs-progs) version src;
-  format = "setuptools";
+  pyproject = true;
 
+  build-system = [
+    setuptools
+  ];
   buildInputs = [
     btrfs-progs
     e2fsprogs
