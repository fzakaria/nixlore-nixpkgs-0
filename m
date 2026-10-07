From: "Arnout Engelen" <arnout@bzzt.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] json-schema-for-humans: 1.5.1 -> 2.0.0
Date: Wed, 07 Oct 2026 10:34:09 +0000
Message-ID: <571268.patch.827932a29c0a@nixpkgs.nixlore.dev>
In-Reply-To: <571268@nixpkgs.nixlore.dev>
References: <571268@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/571268/commits/827932a29c0a98da427769b78425fcb85a6b6de4
X-GitHub-Login: raboof
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

* Checked disabled tests are still failing.
* Checked the tool still works (seems not a lot changed)
---
 .../python-modules/json-schema-for-humans/default.nix | 11 ++---------
 1 file changed, 2 insertions(+), 9 deletions(-)

diff --git a/pkgs/development/python-modules/json-schema-for-humans/default.nix b/pkgs/development/python-modules/json-schema-for-humans/default.nix
index 4d4ed6294eeb..a974077e8830 100644
--- a/pkgs/development/python-modules/json-schema-for-humans/default.nix
+++ b/pkgs/development/python-modules/json-schema-for-humans/default.nix
@@ -18,23 +18,16 @@
 
 buildPythonPackage rec {
   pname = "json-schema-for-humans";
-  version = "1.5.1";
+  version = "2.0.0";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "coveooss";
     repo = "json-schema-for-humans";
     tag = "v${version}";
-    hash = "sha256-k4/+ijlaS/bjLcgobPcq6l4yX84WP1FwfGgYHw+iAdE=";
+    hash = "sha256-sjk2Moq4xMIS5ZXQgEU9DSTe0QMIiNtYWLB6saHpnNA=";
   };
 
-  postPatch = ''
-    substituteInPlace pyproject.toml \
-      --replace-fail 'markdown2 = "^2.5.0"' 'markdown2 = "^2.4.1"'
-  '';
-
-  pythonRelaxDeps = [ "dataclasses-json" ];
-
   build-system = [ poetry-core ];
 
   dependencies = [
