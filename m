From: "Martin Weinelt" <hexa@darmstadt.ccc.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 060/100] python3Packages.notify-py: fix version metadata
Date: Tue, 14 Jul 2026 15:39:30 +0000
Message-ID: <541843.patch.6029273d3b62@nixpkgs.nixlore.dev>
In-Reply-To: <541843@nixpkgs.nixlore.dev>
References: <541843@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/541843/commits/6029273d3b625db1f1695b960eb5209cceaa503b
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/notify-py/default.nix | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/pkgs/development/python-modules/notify-py/default.nix b/pkgs/development/python-modules/notify-py/default.nix
index cfd1b5a9e9ee..6927b2754871 100644
--- a/pkgs/development/python-modules/notify-py/default.nix
+++ b/pkgs/development/python-modules/notify-py/default.nix
@@ -13,6 +13,7 @@
   pytest,
   dbus,
   coreutils,
+  pyprojectVersionPatchHook,
 }:
 
 buildPythonPackage rec {
@@ -43,6 +44,10 @@ buildPythonPackage rec {
     ];
 
   nativeBuildInputs = [
+    pyprojectVersionPatchHook
+  ];
+
+  build-system = [
     poetry-core
   ];
 
