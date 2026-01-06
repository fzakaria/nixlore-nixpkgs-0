From: "Connor Nelson" <Connor@ConnorNelson.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] angr-management: 9.2.147 -> 9.2.154
Date: Tue, 06 Jan 2026 19:53:07 +0000
Message-ID: <477533.patch.16b6ea334b61@nixpkgs.nixlore.dev>
In-Reply-To: <477533@nixpkgs.nixlore.dev>
References: <477533@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/477533/commits/16b6ea334b6172b973297f04c3a9d0e2508873c6
X-GitHub-Login: ConnorNelson
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/angr/angr-management/compare/refs/tags/v9.2.147...v9.2.154

Changelog: https://github.com/angr/angr-management/releases/tag/v9.2.154

Co-authored-by: qzylinra <225773816+qzylinra@users.noreply.github.com>
---
 maintainers/maintainer-list.nix             |  5 ++++
 pkgs/by-name/an/angr-management/package.nix | 30 ++++++++++++++-------
 2 files changed, 25 insertions(+), 10 deletions(-)

diff --git a/maintainers/maintainer-list.nix b/maintainers/maintainer-list.nix
index c8d977b36e53..c61d9948f86e 100644
--- a/maintainers/maintainer-list.nix
+++ b/maintainers/maintainer-list.nix
@@ -5336,6 +5336,11 @@
     name = "Connor Baker";
     githubId = 3880346;
   };
+  connornelson = {
+    github = "ConnorNelson";
+    githubId = 5953003;
+    name = "Connor Nelson";
+  };
   conradmearns = {
     email = "conradmearns+github@pm.me";
     github = "ConradMearns";
diff --git a/pkgs/by-name/an/angr-management/package.nix b/pkgs/by-name/an/angr-management/package.nix
index f1562a2137f0..de685658d86f 100644
--- a/pkgs/by-name/an/angr-management/package.nix
+++ b/pkgs/by-name/an/angr-management/package.nix
@@ -1,27 +1,34 @@
 {
   lib,
   fetchFromGitHub,
-  python3,
+  python312,
+  xorg,
 }:
 
-python3.pkgs.buildPythonApplication rec {
+python312.pkgs.buildPythonApplication rec {
   pname = "angr-management";
-  version = "9.2.147";
+  version = "9.2.154";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "angr";
     repo = "angr-management";
     tag = "v${version}";
-    hash = "sha256-WPnrLgYae8rRwdhciGrc+z+OjYtkGFslODmBZx+3KPU=";
+    hash = "sha256-ZaQRXCt6u5FGApiXTToJdIXBnBLv3emo13YG5ip0lJA=";
   };
 
-  pythonRelaxDeps = [ "binsync" ];
+  pythonRelaxDeps = [
+    "angr"
+    "binsync"
+    "qtawesome"
+  ];
 
-  build-system = with python3.pkgs; [ setuptools ];
+  buildInputs = [ xorg.xcbutilcursor ];
+
+  build-system = with python312.pkgs; [ setuptools ];
 
   dependencies =
-    with python3.pkgs;
+    with python312.pkgs;
     (
       [
         # requirements from setup.cfg
@@ -47,7 +54,7 @@ python3.pkgs.buildPythonApplication rec {
         pyzmq
         traitlets
       ]
-      ++ angr.optional-dependencies.AngrDB
+      ++ angr.optional-dependencies.angrdb
       ++ requests.optional-dependencies.socks
       ++ thefuzz.optional-dependencies.speedup
     );
@@ -55,11 +62,14 @@ python3.pkgs.buildPythonApplication rec {
   pythonImportsCheck = [ "angrmanagement" ];
 
   meta = {
-    description = "The official angr GUI";
+    description = "Graphical binary analysis tool powered by the angr binary analysis platform";
     homepage = "https://github.com/angr/angr-management";
     changelog = "https://github.com/angr/angr-management/releases/tag/${src.tag}";
     license = lib.licenses.bsd2;
-    maintainers = with lib.maintainers; [ scoder12 ];
+    maintainers = with lib.maintainers; [
+      connornelson
+      scoder12
+    ];
     mainProgram = "angr-management";
   };
 }
