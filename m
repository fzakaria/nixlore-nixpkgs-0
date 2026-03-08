From: "Emilia Bopp" <contact@ebopp.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.schwifty: fix GitHub release tag for changelog
Date: Sun, 08 Mar 2026 15:15:40 +0000
Message-ID: <497931.patch.f2afe686bedc@nixpkgs.nixlore.dev>
In-Reply-To: <497931@nixpkgs.nixlore.dev>
References: <497931@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/497931/commits/f2afe686bedc718a84d0d925e0267ec206e4e301
X-GitHub-Login: milibopp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/schwifty/default.nix       | 19 ++++++++++++++++++-
 1 file changed, 18 insertions(+), 1 deletion(-)

diff --git a/pkgs/development/python-modules/schwifty/default.nix b/pkgs/development/python-modules/schwifty/default.nix
index ba5cb0e4ee65..d030eba15418 100644
--- a/pkgs/development/python-modules/schwifty/default.nix
+++ b/pkgs/development/python-modules/schwifty/default.nix
@@ -21,6 +21,22 @@
   pythonOlder,
 }:
 
+let
+  inherit (lib.versions) major minor patch;
+  inherit (lib.strings) concatStringsSep replicate;
+  inherit (builtins) stringLength;
+
+  pad = char: length: input:
+    (replicate (lib.max 0 (length - stringLength input)) char) + input;
+
+  toCalVer = version:
+    concatStringsSep "." [
+      (major version)
+      (pad "0" 2 (minor version))
+      (patch version)
+    ];
+
+in
 buildPythonPackage rec {
   pname = "schwifty";
   version = "2026.1.0";
@@ -55,7 +71,8 @@ buildPythonPackage rec {
   pythonImportsCheck = [ "schwifty" ];
 
   meta = {
-    changelog = "https://github.com/mdomke/schwifty/blob/${version}/CHANGELOG.rst";
+    # The version here must be converted as release tags on PyPI and GitHub have different zero-padding
+    changelog = "https://github.com/mdomke/schwifty/blob/${toCalVer version}/CHANGELOG.rst";
     description = "Validate/generate IBANs and BICs";
     homepage = "https://github.com/mdomke/schwifty";
     license = lib.licenses.mit;
