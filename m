From: =?utf-8?q?Robert_Sch=C3=BCtz?= <nix@dotlambda.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 33/76] python3Packages.victron-ble-ha-parser: 0.4.10 -> 0.6.2
Date: Mon, 30 Mar 2026 05:26:52 +0000
Message-ID: <504899.patch.1aa4b61ead25@nixpkgs.nixlore.dev>
In-Reply-To: <504899@nixpkgs.nixlore.dev>
References: <504899@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/504899/commits/1aa4b61ead25aaf2ad9629bca56b22c052c6ba02
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/rajlaud/victron-ble-ha-parser/compare/v0.4.10...v0.6.2

Changelog: https://github.com/rajlaud/victron-ble-ha-parser/releases/tag/v0.6.2
---
 .../python-modules/victron-ble-ha-parser/default.nix      | 8 ++++++--
 1 file changed, 6 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/victron-ble-ha-parser/default.nix b/pkgs/development/python-modules/victron-ble-ha-parser/default.nix
index 8967675c5135..9b33483ae634 100644
--- a/pkgs/development/python-modules/victron-ble-ha-parser/default.nix
+++ b/pkgs/development/python-modules/victron-ble-ha-parser/default.nix
@@ -10,18 +10,22 @@
 
 buildPythonPackage rec {
   pname = "victron-ble-ha-parser";
-  version = "0.4.10";
+  version = "0.6.2";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "rajlaud";
     repo = "victron-ble-ha-parser";
     tag = "v${version}";
-    hash = "sha256-mvQrY1f3Da621yMgTzxduZQ0pxCJN6j7+6pgFwgl4Rs=";
+    hash = "sha256-CwixmpjLxZX858u/JRt6UtJQNh8wFAZd9g/xgqZzrEs=";
   };
 
   build-system = [ setuptools ];
 
+  pythonRelaxDeps = [
+    "victron-ble"
+  ];
+
   dependencies = [
     bluetooth-sensor-state-data
     sensor-state-data
