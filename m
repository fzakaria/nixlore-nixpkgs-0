From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.influxdb-client: 1.49.0 -> 1.50.0
Date: Thu, 05 Feb 2026 05:26:43 +0000
Message-ID: <487132.patch.b64aca8b1582@nixpkgs.nixlore.dev>
In-Reply-To: <487132@nixpkgs.nixlore.dev>
References: <487132@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/487132/commits/b64aca8b1582f06c36773d57a9c47ec15c1840e1
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../development/python-modules/influxdb-client/default.nix | 7 ++++---
 1 file changed, 4 insertions(+), 3 deletions(-)

diff --git a/pkgs/development/python-modules/influxdb-client/default.nix b/pkgs/development/python-modules/influxdb-client/default.nix
index ba0c5e43bc62..5a5d6a226783 100644
--- a/pkgs/development/python-modules/influxdb-client/default.nix
+++ b/pkgs/development/python-modules/influxdb-client/default.nix
@@ -9,6 +9,7 @@
   numpy,
   pandas,
   python-dateutil,
+  pythonAtLeast,
   reactivex,
   setuptools,
   urllib3,
@@ -16,14 +17,15 @@
 
 buildPythonPackage rec {
   pname = "influxdb-client";
-  version = "1.49.0";
+  version = "1.50.0";
   pyproject = true;
+  disabled = pythonAtLeast "3.14";
 
   src = fetchFromGitHub {
     owner = "influxdata";
     repo = "influxdb-client-python";
     tag = "v${version}";
-    hash = "sha256-lu3we/KXwP3oC9bfv6gzbwacOVLGSuPBf9giwmsHXgI=";
+    hash = "sha256-39ioVlTgvICHArTNhfXZQ+WrUda2B5LxLtMwXWp6krU=";
   };
 
   build-system = [ setuptools ];
@@ -32,7 +34,6 @@ buildPythonPackage rec {
     certifi
     python-dateutil
     reactivex
-    setuptools
     urllib3
   ];
 
