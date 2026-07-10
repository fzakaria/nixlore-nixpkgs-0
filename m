From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 02/15] python3Packages.weblate-schemas: 2026.4 -> 2026.6
Date: Fri, 10 Jul 2026 13:54:32 +0000
Message-ID: <540351.patch.b46f0e19984c@nixpkgs.nixlore.dev>
In-Reply-To: <540351@nixpkgs.nixlore.dev>
References: <540351@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/540351/commits/b46f0e19984c43eacebee83e4a48d756bf87bdaf
X-GitHub-Login: erictapen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/WeblateOrg/weblate_schemas/compare/2026.4...2026.8

Changelog: https://github.com/WeblateOrg/weblate_schemas/blob/2026.8/CHANGES.rst
---
 .../python-modules/weblate-schemas/default.nix         | 10 +++++-----
 1 file changed, 5 insertions(+), 5 deletions(-)

diff --git a/pkgs/development/python-modules/weblate-schemas/default.nix b/pkgs/development/python-modules/weblate-schemas/default.nix
index 90f453231092..a4ad91ae5197 100644
--- a/pkgs/development/python-modules/weblate-schemas/default.nix
+++ b/pkgs/development/python-modules/weblate-schemas/default.nix
@@ -3,19 +3,18 @@
   buildPythonPackage,
   fetchFromGitHub,
   setuptools,
-  fqdn,
   jsonschema,
-  rfc3987,
-  strict-rfc3339,
   fedora-messaging,
   pytestCheckHook,
+  pytest-cov-stub,
 }:
 
 buildPythonPackage (finalAttrs: {
   pname = "weblate-schemas";
-  version = "2026.4";
+  version = "2026.8";
 
   pyproject = true;
+  __structuredAttrs = true;
 
   # nixpkgs-update: no auto update
   # Only weblate uses this and we want to follow its version constraints
@@ -23,7 +22,7 @@ buildPythonPackage (finalAttrs: {
     owner = "WeblateOrg";
     repo = "weblate_schemas";
     tag = finalAttrs.version;
-    hash = "sha256-OPuhRsUmVte54UPNna76N5Kbg1Tl7p8OdKbE6VHWcvg=";
+    hash = "sha256-0RiRD5CGzVSDE+83VYpZBQ4L6axmRrhnNQvQ1VChOLE=";
   };
 
   build-system = [ setuptools ];
@@ -34,6 +33,7 @@ buildPythonPackage (finalAttrs: {
 
   nativeCheckInputs = [
     pytestCheckHook
+    pytest-cov-stub
     fedora-messaging
   ]
   ++ jsonschema.optional-dependencies.format;
