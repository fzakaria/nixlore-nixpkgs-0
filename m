From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] python3Packages.requests-http-signature: 0.7.1 -> 2.0.0
Date: Sat, 24 Oct 2026 19:12:38 +0000
Message-ID: <578443.patch.32a9378f0b75@nixpkgs.nixlore.dev>
In-Reply-To: <578443@nixpkgs.nixlore.dev>
References: <578443@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/578443/commits/32a9378f0b75fdd280391da984bb06012d703e7c
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/pyauth/requests-http-signature/compare/v0.7.1...v2.0.0

Changelog: https://github.com/pyauth/requests-http-signature/releases/tag/v2.0.0
---
 .../requests-http-signature/default.nix       | 29 ++++++++++++-------
 1 file changed, 19 insertions(+), 10 deletions(-)

diff --git a/pkgs/development/python-modules/requests-http-signature/default.nix b/pkgs/development/python-modules/requests-http-signature/default.nix
index f28377af0f9e..913778089a14 100644
--- a/pkgs/development/python-modules/requests-http-signature/default.nix
+++ b/pkgs/development/python-modules/requests-http-signature/default.nix
@@ -2,31 +2,39 @@
   lib,
   buildPythonPackage,
   fetchFromGitHub,
+  hatch-vcs,
+  hatchling,
   http-message-signatures,
   http-sfv,
-  requests,
   pytestCheckHook,
-  setuptools-scm,
+  requests,
+  urllib3,
 }:
 
-buildPythonPackage rec {
+buildPythonPackage (finalAttrs: {
   pname = "requests-http-signature";
-  version = "0.7.1";
-  format = "setuptools";
+  version = "2.0.0";
+  pyproject = true;
 
   src = fetchFromGitHub {
     owner = "pyauth";
     repo = "requests-http-signature";
-    rev = "v${version}";
-    hash = "sha256-sW2vYqT/nY27DvEKHdptc3dUpuqKmD7PLMs+Xp+cpeU=";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-v+oO1j3VqACNMg8DBpKPURuW6d/ST2CLtBm4NCx7nAw=";
   };
 
-  nativeBuildInputs = [ setuptools-scm ];
+  pythonRelaxDeps = [ "urllib3" ];
+
+  build-system = [
+    hatch-vcs
+    hatchling
+  ];
 
-  propagatedBuildInputs = [
+  dependencies = [
     http-message-signatures
     http-sfv
     requests
+    urllib3
   ];
 
   nativeCheckInputs = [ pytestCheckHook ];
@@ -43,7 +51,8 @@ buildPythonPackage rec {
   meta = {
     description = "Requests authentication module for HTTP Signature";
     homepage = "https://github.com/kislyuk/requests-http-signature";
+    changelog = "https://github.com/pyauth/requests-http-signature/releases/tag/${finalAttrs.src.tag}";
     license = lib.licenses.asl20;
     maintainers = [ ];
   };
-}
+})
