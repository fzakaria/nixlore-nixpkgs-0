From: "confus" <con-f-use@gmx.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] devpi-web: disable deleted mirror index test
Date: Thu, 19 Mar 2026 23:41:06 +0000
Message-ID: <501458.patch.dcaf75a1936c@nixpkgs.nixlore.dev>
In-Reply-To: <501458@nixpkgs.nixlore.dev>
References: <501458@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/501458/commits/dcaf75a1936c3d5894616702d13dc8dee9b6d61d
X-GitHub-Login: con-f-use
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Was newly added and fails only on darwin. The underlying feature seems
to work fine, see: https://github.com/devpi/devpi/issues/1114
---
 pkgs/development/python-modules/devpi-web/default.nix | 6 ++++++
 1 file changed, 6 insertions(+)

diff --git a/pkgs/development/python-modules/devpi-web/default.nix b/pkgs/development/python-modules/devpi-web/default.nix
index e4d7df24bf20..ac54b3525e73 100644
--- a/pkgs/development/python-modules/devpi-web/default.nix
+++ b/pkgs/development/python-modules/devpi-web/default.nix
@@ -1,5 +1,6 @@
 {
   lib,
+  stdenv,
   buildPythonPackage,
   fetchFromGitHub,
   gitUpdater,
@@ -70,6 +71,11 @@ buildPythonPackage (finalAttrs: {
     webtest
   ];
 
+  disabledTests = lib.optionals stdenv.hostPlatform.isDarwin [
+    # https://github.com/devpi/devpi/issues/1114
+    "test_dont_index_deleted_mirror"
+  ];
+
   pythonImportsCheck = [ "devpi_web" ];
 
   # devpi uses a monorepo for server, common, client and web
