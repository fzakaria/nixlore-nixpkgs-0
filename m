From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] quark-engine: 25.6.1 -> 26.11.1
Date: Fri, 20 Nov 2026 19:15:06 +0000
Message-ID: <590968.patch.4df0ac944269@nixpkgs.nixlore.dev>
In-Reply-To: <590968@nixpkgs.nixlore.dev>
References: <590968@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/590968/commits/4df0ac944269e5c2d004095b46b9bc12c3f28293
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/ev-flow/quark-engine/compare/v25.6.1...v26.11.1

Changelog: https://github.com/ev-flow/quark-engine/releases/tag/v26.11.1
---
 pkgs/by-name/qu/quark-engine/package.nix | 17 ++++++++++-------
 1 file changed, 10 insertions(+), 7 deletions(-)

diff --git a/pkgs/by-name/qu/quark-engine/package.nix b/pkgs/by-name/qu/quark-engine/package.nix
index c6cbc28dd058..4afc10571d54 100644
--- a/pkgs/by-name/qu/quark-engine/package.nix
+++ b/pkgs/by-name/qu/quark-engine/package.nix
@@ -16,25 +16,33 @@ let
 in
 pythonPackages.buildPythonApplication (finalAttrs: {
   pname = "quark-engine";
-  version = "25.6.1";
+  version = "26.11.1";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "ev-flow";
     repo = "quark-engine";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-DAD37fzswY3c0d+ubOCYImxs4qyD4fhC3m2l0iD977A=";
+    hash = "sha256-EtTlhRQf+aLG0odF4/+l8vd8vzL/GP+ltIA8aMPPL9c=";
   };
 
+  pythonRelaxDeps = [
+    "androguard"
+    "pathvalidate"
+    "r2pipe"
+  ];
+
   build-system = with pythonPackages; [ setuptools ];
 
   dependencies = with pythonPackages; [
     androguard
     click
     colorama
+    dextrace
     gitMinimal
     graphviz
     pandas
+    pathvalidate
     plotly
     prettytable
     prompt-toolkit
@@ -44,11 +52,6 @@ pythonPackages.buildPythonApplication (finalAttrs: {
     tqdm
   ];
 
-  pythonRelaxDeps = [
-    "r2pipe"
-    "androguard"
-  ];
-
   # Project has no tests
   doCheck = false;
 
