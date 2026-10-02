From: "Gaetan Lepage" <gaetan@glepage.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] python3Packages.trafilatura: 2.2.0 -> 2.3.0
Date: Fri, 02 Oct 2026 17:22:40 +0000
Message-ID: <569519.patch.5174cb2c170c@nixpkgs.nixlore.dev>
In-Reply-To: <569519@nixpkgs.nixlore.dev>
References: <569519@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/569519/commits/5174cb2c170c38390af9c17c749e405b2e61e7d2
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/adbar/trafilatura/compare/v2.2.0...v2.3.0

Changelog: https://github.com/adbar/trafilatura/blob/v2.3.0/HISTORY.md
---
 .../python-modules/trafilatura/default.nix            | 11 +++++++++--
 1 file changed, 9 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/trafilatura/default.nix b/pkgs/development/python-modules/trafilatura/default.nix
index 034c72ea69c2..1e571031ccd3 100644
--- a/pkgs/development/python-modules/trafilatura/default.nix
+++ b/pkgs/development/python-modules/trafilatura/default.nix
@@ -23,7 +23,7 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "trafilatura";
-  version = "2.2.0";
+  version = "2.3.0";
   pyproject = true;
   __structuredAttrs = true;
 
@@ -31,11 +31,16 @@ buildPythonPackage (finalAttrs: {
     owner = "adbar";
     repo = "trafilatura";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-U6sqUuPQZiv7VMCJ5lLJ3qqdEBq60J82nHHlGdCOyX4=";
+    hash = "sha256-Bf50Q+rJaRy3SoWyInzNWs37slDBfSlWxRddf3eqqLM=";
   };
 
   build-system = [ setuptools ];
 
+  pythonRelaxDeps = [
+    "charset_normalizer"
+    "lxml"
+    "urllib3"
+  ];
   dependencies = [
     certifi
     charset-normalizer
@@ -70,6 +75,8 @@ buildPythonPackage (finalAttrs: {
 
   pythonImportsCheck = [ "trafilatura" ];
 
+  __darwinAllowLocalNetworking = true;
+
   meta = {
     description = "Python package and command-line tool designed to gather text on the Web";
     homepage = "https://trafilatura.readthedocs.io";
