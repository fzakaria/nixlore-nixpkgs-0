From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] python3Packages.openhomedevice: migrate to finalAttrs
Date: Sun, 26 Jul 2026 09:56:26 +0000
Message-ID: <545894.patch.44e8e3609da4@nixpkgs.nixlore.dev>
In-Reply-To: <545894@nixpkgs.nixlore.dev>
References: <545894@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/545894/commits/44e8e3609da4ea6b2232b047ada18b0f8155cbec
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/openhomedevice/default.nix          | 10 +++++-----
 1 file changed, 5 insertions(+), 5 deletions(-)

diff --git a/pkgs/development/python-modules/openhomedevice/default.nix b/pkgs/development/python-modules/openhomedevice/default.nix
index 31bd4afecc13..2ad8ecd8adce 100644
--- a/pkgs/development/python-modules/openhomedevice/default.nix
+++ b/pkgs/development/python-modules/openhomedevice/default.nix
@@ -9,7 +9,7 @@
   setuptools,
 }:
 
-buildPythonPackage rec {
+buildPythonPackage (finalAttrs: {
   pname = "openhomedevice";
   version = "2.3.1";
   pyproject = true;
@@ -17,13 +17,13 @@ buildPythonPackage rec {
   src = fetchFromGitHub {
     owner = "bazwilliams";
     repo = "openhomedevice";
-    tag = version;
+    tag = finalAttrs.version;
     hash = "sha256-u05aciRFCnqMJRClUMApAPDLpXOKn4wUTLgvR7BVZTA=";
   };
 
   postPatch = ''
     substituteInPlace setup.py \
-      --replace-fail "version = '2.2.1'," "version = '${version}',"
+      --replace-fail "version = '2.2.1'," "version = '${finalAttrs.version}',"
   '';
 
   build-system = [ setuptools ];
@@ -45,8 +45,8 @@ buildPythonPackage rec {
   meta = {
     description = "Python module to access Linn Ds and Openhome devices";
     homepage = "https://github.com/bazwilliams/openhomedevice";
-    changelog = "https://github.com/bazwilliams/openhomedevice/releases/tag/${version}";
+    changelog = "https://github.com/bazwilliams/openhomedevice/releases/tag/${finalAttrs.src.tag}";
     license = lib.licenses.mit;
     maintainers = with lib.maintainers; [ fab ];
   };
-}
+})
