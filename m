From: =?utf-8?q?Sandro_J=C3=A4ckel?= <sandro.jaeckel@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] python313Packages.pylink-square: add passthru.tests with pyocd
Date: Sun, 08 Mar 2026 14:25:21 +0000
Message-ID: <497916.patch.f33df830a987@nixpkgs.nixlore.dev>
In-Reply-To: <497916@nixpkgs.nixlore.dev>
References: <497916@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/497916/commits/f33df830a9879818ebc195d1e0572704b7a4755c
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/pylink-square/default.nix | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/pkgs/development/python-modules/pylink-square/default.nix b/pkgs/development/python-modules/pylink-square/default.nix
index 8dbc0145b610..117628ec4283 100644
--- a/pkgs/development/python-modules/pylink-square/default.nix
+++ b/pkgs/development/python-modules/pylink-square/default.nix
@@ -13,6 +13,7 @@
   # tests
   mock,
   pytestCheckHook,
+  pyocd,
 }:
 
 buildPythonPackage rec {
@@ -53,6 +54,10 @@ buildPythonPackage rec {
     "test_set_log_file_success"
   ];
 
+  passthru.tests = {
+    inherit pyocd;
+  };
+
   meta = {
     description = "Python interface for the SEGGER J-Link";
     homepage = "https://github.com/square/pylink";
