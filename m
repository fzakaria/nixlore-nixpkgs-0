From: "Timo Gottszky" <timogottszky+git@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 028/100] python3Packages.syslog-rfc5424-formatter: migrate to pyproject
Date: Sun, 14 Jun 2026 00:12:20 +0000
Message-ID: <531500.patch.2ca789232f46@nixpkgs.nixlore.dev>
In-Reply-To: <531500@nixpkgs.nixlore.dev>
References: <531500@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/531500/commits/2ca789232f46ce8635f0f9f24f5aa6027429f006
X-GitHub-Login: r-burns
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/syslog-rfc5424-formatter/default.nix  | 9 +++++++--
 1 file changed, 7 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/syslog-rfc5424-formatter/default.nix b/pkgs/development/python-modules/syslog-rfc5424-formatter/default.nix
index b4dd7387af09..aadb2d5e5ee4 100644
--- a/pkgs/development/python-modules/syslog-rfc5424-formatter/default.nix
+++ b/pkgs/development/python-modules/syslog-rfc5424-formatter/default.nix
@@ -2,12 +2,13 @@
   lib,
   buildPythonPackage,
   fetchFromGitHub,
+  setuptools,
 }:
 
 buildPythonPackage (finalAttrs: {
   pname = "syslog-rfc5424-formatter";
   version = "1.2.3";
-  format = "setuptools";
+  pyproject = true;
 
   __structuredAttrs = true;
 
@@ -18,7 +19,11 @@ buildPythonPackage (finalAttrs: {
     hash = "sha256-dvRSOMXRmZf0vEEyX6H7OBSfo/PgyOLKuDS8X6g4qe0=";
   };
 
-  # Tests are not picked up, review later again
+  build-system = [
+    setuptools
+  ];
+
+  # Tests depend on syslog_rfc5424_parser, which we don't package
   doCheck = false;
 
   pythonImportsCheck = [ "syslog_rfc5424_formatter" ];
