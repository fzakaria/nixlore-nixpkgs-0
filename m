From: =?utf-8?q?Sandro_J=C3=A4ckel?= <sandro.jaeckel@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] python314Packages.cliff: fix build after python 3.14.3 update
Date: Tue, 24 Feb 2026 00:39:31 +0000
Message-ID: <493495.patch.31655d889b0a@nixpkgs.nixlore.dev>
In-Reply-To: <493495@nixpkgs.nixlore.dev>
References: <493495@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/493495/commits/31655d889b0ae6f97b4737f7ca585039daf053e3
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/cliff/default.nix | 9 +++++++++
 1 file changed, 9 insertions(+)

diff --git a/pkgs/development/python-modules/cliff/default.nix b/pkgs/development/python-modules/cliff/default.nix
index 0df619720321..1058424f75c9 100644
--- a/pkgs/development/python-modules/cliff/default.nix
+++ b/pkgs/development/python-modules/cliff/default.nix
@@ -1,6 +1,7 @@
 {
   lib,
   buildPythonPackage,
+  fetchpatch,
   fetchPypi,
   autopage,
   cmd2,
@@ -23,6 +24,14 @@ buildPythonPackage rec {
     hash = "sha256-6Um1hbm2RUnehziM79Seh91jCVziufO5j5Ej182Uvho=";
   };
 
+  patches = [
+    # Fix compatibility with Python 3.14.3
+    (fetchpatch {
+      url = "https://github.com/openstack/cliff/commit/391261c849c994ca2d3f42926497e633047ed8c7.patch";
+      hash = "sha256-jcjZKJlcJ8C4VKJejb/bjJ6Li4JjeC2xWK/nFWzIL2c=";
+    })
+  ];
+
   build-system = [
     openstackdocstheme
     pbr
