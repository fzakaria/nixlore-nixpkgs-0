From: =?utf-8?q?Sandro_J=C3=A4ckel?= <sandro.jaeckel@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 080/100] python3Packages.pychromecast: 14.0.10 -> 14.1.1
Date: Fri, 06 Nov 2026 01:24:49 +0000
Message-ID: <583840.patch.761c88f11c5d@nixpkgs.nixlore.dev>
In-Reply-To: <583840@nixpkgs.nixlore.dev>
References: <583840@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/583840/commits/761c88f11c5d3dfe733b5e8f5529aae2862739e1
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changelog: https://github.com/home-assistant-libs/pychromecast/releases/tag/14.1.1
---
 .../python-modules/pychromecast/default.nix        | 14 ++++++++------
 1 file changed, 8 insertions(+), 6 deletions(-)

diff --git a/pkgs/development/python-modules/pychromecast/default.nix b/pkgs/development/python-modules/pychromecast/default.nix
index 13876af9da69..237a224c47ac 100644
--- a/pkgs/development/python-modules/pychromecast/default.nix
+++ b/pkgs/development/python-modules/pychromecast/default.nix
@@ -4,26 +4,27 @@
   casttube,
   fetchFromGitHub,
   protobuf,
+  pytestCheckHook,
   setuptools,
   zeroconf,
 }:
 
 buildPythonPackage rec {
   pname = "pychromecast";
-  version = "14.0.10";
+  version = "14.1.1";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "home-assistant-libs";
     repo = "pychromecast";
     tag = version;
-    hash = "sha256-m9rucHSiApT0Xqkf4sjVRehcGGgvbaoGgbT/s3SLxKI=";
+    hash = "sha256-XoJUo/tTicv3jIzhgXovu+EBPVftRutkha4ZfdUWLvw=";
   };
 
   postPatch = ''
     substituteInPlace pyproject.toml \
-       --replace-fail "setuptools>=65.6,<83.0" setuptools \
-       --replace-fail "wheel>=0.37.1,<0.47.0" wheel
+       --replace-fail "setuptools>=65.6,<85.0" setuptools \
+       --replace-fail "wheel>=0.37.1,<0.49.0" wheel
   '';
 
   build-system = [ setuptools ];
@@ -34,8 +35,9 @@ buildPythonPackage rec {
     zeroconf
   ];
 
-  # no tests available
-  doCheck = false;
+  nativeCheckInputs = [
+    pytestCheckHook
+  ];
 
   pythonImportsCheck = [ "pychromecast" ];
 
