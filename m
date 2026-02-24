From: =?utf-8?q?Ga=C3=ABl_James?= <gaeljames@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.termgraph: fix build
Date: Tue, 24 Feb 2026 21:29:49 +0000
Message-ID: <493798.patch.9040a41cf932@nixpkgs.nixlore.dev>
In-Reply-To: <493798@nixpkgs.nixlore.dev>
References: <493798@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/493798/commits/9040a41cf932d093281232feb86cef77b3b66819
X-GitHub-Login: gaelj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/termgraph/default.nix | 5 ++++-
 1 file changed, 4 insertions(+), 1 deletion(-)

diff --git a/pkgs/development/python-modules/termgraph/default.nix b/pkgs/development/python-modules/termgraph/default.nix
index 8eeef9940d16..1ed4c7eeb11d 100644
--- a/pkgs/development/python-modules/termgraph/default.nix
+++ b/pkgs/development/python-modules/termgraph/default.nix
@@ -2,6 +2,7 @@
   buildPythonPackage,
   colorama,
   fetchFromGitHub,
+  hatchling,
   lib,
   pytestCheckHook,
 }:
@@ -9,7 +10,7 @@
 buildPythonPackage rec {
   pname = "termgraph";
   version = "0.7.5";
-  format = "setuptools";
+  pyproject = true;
 
   src = fetchFromGitHub {
     owner = "mkaz";
@@ -18,6 +19,8 @@ buildPythonPackage rec {
     hash = "sha256-DptokK79yAfQDuhN2d/HfcaRq//0pF81VkhMfz05Hb0=";
   };
 
+  build-system = [ hatchling ];
+
   propagatedBuildInputs = [ colorama ];
 
   nativeCheckInputs = [ pytestCheckHook ];
