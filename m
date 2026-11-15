From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] python3Packages.serializable: modernize
Date: Sun, 15 Nov 2026 02:40:53 +0000
Message-ID: <588448.patch.6a9fe0d89a1b@nixpkgs.nixlore.dev>
In-Reply-To: <588448@nixpkgs.nixlore.dev>
References: <588448@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/588448/commits/6a9fe0d89a1ba8845106ec99549b4cdc44729de4
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/serializable/default.nix   | 26 ++++++++-----------
 1 file changed, 11 insertions(+), 15 deletions(-)

diff --git a/pkgs/development/python-modules/serializable/default.nix b/pkgs/development/python-modules/serializable/default.nix
index 44dd00a3d0ea..6359931e1351 100644
--- a/pkgs/development/python-modules/serializable/default.nix
+++ b/pkgs/development/python-modules/serializable/default.nix
@@ -1,38 +1,34 @@
 {
+  lib,
   buildPythonPackage,
   fetchFromGitHub,
-  lib,
-  simplejson,
-  six,
+  setuptools,
   typechecks,
 }:
 
-buildPythonPackage {
+buildPythonPackage (finalAttrs: {
   pname = "serializable";
   version = "1.7.0";
-  format = "setuptools";
+  pyproject = true;
 
   src = fetchFromGitHub {
     owner = "openvax";
     repo = "serializable";
-    # See https://github.com/openvax/serializable/issues/7. As of 2023-07-13,
-    # they do no have version tags.
-    rev = "ed309a6f8f2590b525fc0f93c00549223c8c944f";
-    hash = "sha256-AXlgIc1B7bkR+joXn6ZSxk/t848CWlgVZp8WIsSZFKQ=";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-AvwoXxCWs2RF6F15mjrce84Vmg1N53V6Jk/HoOW/R70=";
   };
 
-  propagatedBuildInputs = [
-    simplejson
-    six
-    typechecks
-  ];
+  build-system = [ setuptools ];
+
+  dependencies = [ typechecks ];
 
   pythonImportsCheck = [ "serializable" ];
 
   meta = {
     description = "Base class with serialization methods for user-defined Python objects";
     homepage = "https://github.com/openvax/serializable";
+    changelog = "https://github.com/openvax/serializable/releases/tag/${finalAttrs.src.tag}";
     license = lib.licenses.asl20;
     maintainers = with lib.maintainers; [ samuela ];
   };
-}
+})
