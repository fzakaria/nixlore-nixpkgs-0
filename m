From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] python313Packages.goodwe: 0.4.8 -> 0.4.9
Date: Sun, 08 Feb 2026 15:47:57 +0000
Message-ID: <488379.patch.ec41ac2498e5@nixpkgs.nixlore.dev>
In-Reply-To: <488379@nixpkgs.nixlore.dev>
References: <488379@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/488379/commits/ec41ac2498e54d6d09dd2c8cbbfbaa3bc21ab2bb
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changelog: https://github.com/marcelblijleven/goodwe/releases/tag/v0.4.9
---
 pkgs/development/python-modules/goodwe/default.nix | 10 ++--------
 1 file changed, 2 insertions(+), 8 deletions(-)

diff --git a/pkgs/development/python-modules/goodwe/default.nix b/pkgs/development/python-modules/goodwe/default.nix
index ae1029b6dfe7..3055e526d397 100644
--- a/pkgs/development/python-modules/goodwe/default.nix
+++ b/pkgs/development/python-modules/goodwe/default.nix
@@ -8,22 +8,16 @@
 
 buildPythonPackage rec {
   pname = "goodwe";
-  version = "0.4.8";
+  version = "0.4.9";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "marcelblijleven";
     repo = "goodwe";
     tag = "v${version}";
-    hash = "sha256-EsMv4hzGsAV9OTFo2b/omM4hx7XxUcdO6rrMzQ3DmNQ=";
+    hash = "sha256-WHLvfAlwhcA0JFSWfwUPsJ9dWmadIjyonXEP3Bb6WKE=";
   };
 
-  postPatch = ''
-    substituteInPlace setup.cfg \
-      --replace-fail "'marcelblijleven@gmail.com" "marcelblijleven@gmail.com" \
-      --replace-fail "version: file: VERSION" "version = ${version}"
-  '';
-
   build-system = [ setuptools ];
 
   nativeCheckInputs = [ pytestCheckHook ];
