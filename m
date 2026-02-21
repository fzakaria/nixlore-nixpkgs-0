From: "Jost Alemann" <alemann@posteo.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] gogdl: 1.2.0 -> 1.2.1
Date: Sat, 21 Feb 2026 21:20:12 +0000
Message-ID: <492867.patch.3cf8ed3fb08e@nixpkgs.nixlore.dev>
In-Reply-To: <492867@nixpkgs.nixlore.dev>
References: <492867@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/492867/commits/3cf8ed3fb08ef62de991b51e98a88e105e428e1a
X-GitHub-Login: TomaSajt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changelog:
https://github.com/Heroic-Games-Launcher/heroic-gogdl/releases/tag/v1.2.1
Diff:
https://github.com/Heroic-Games-Launcher/heroic-gogdl/compare/v1.2.0...v1.2.1
---
 pkgs/by-name/go/gogdl/package.nix | 13 +++++--------
 1 file changed, 5 insertions(+), 8 deletions(-)

diff --git a/pkgs/by-name/go/gogdl/package.nix b/pkgs/by-name/go/gogdl/package.nix
index f1c3d7f87bb5..4b321599ffff 100644
--- a/pkgs/by-name/go/gogdl/package.nix
+++ b/pkgs/by-name/go/gogdl/package.nix
@@ -4,22 +4,19 @@
   fetchFromGitHub,
 }:
 
-python3Packages.buildPythonApplication {
+python3Packages.buildPythonApplication rec {
   pname = "gogdl";
-  version = "1.2.0";
-  format = "pyproject";
+  version = "1.2.1";
+  pyproject = true;
 
   src = fetchFromGitHub {
     owner = "Heroic-Games-Launcher";
     repo = "heroic-gogdl";
-    # two commits after the v1.2.0 tag, because the release messed up submodule fetching
-    rev = "9759dfb1f50e0c68854f938e9568d84cab59652c";
+    tag = "v${version}";
     fetchSubmodules = true;
-    hash = "sha256-yjiPHEiZjs9TnBRaKzm1TpLcPK0tfIrzM30DX66m+1Y=";
+    hash = "sha256-qYarDcwrVrTpLHQYdWQvXL5+V1wMyL06+n5t6LXKBHI=";
   };
 
-  disabled = python3Packages.pythonOlder "3.8";
-
   build-system = with python3Packages; [
     setuptools
   ];
