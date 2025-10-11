From: "Gaetan Lepage" <gaetan@glepage.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.textual: 6.2.1 -> 6.3.0
Date: Sat, 11 Oct 2025 12:33:20 +0000
Message-ID: <450985.patch.93b2b67e3b27@nixpkgs.nixlore.dev>
In-Reply-To: <450985@nixpkgs.nixlore.dev>
References: <450985@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/450985/commits/93b2b67e3b277887fde01701151c9512efd908fb
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/Textualize/textual/compare/v6.2.1...v6.3.0

Changelog: https://github.com/Textualize/textual/blob/v6.3.0/CHANGELOG.md
---
 pkgs/development/python-modules/textual/default.nix | 7 +++++--
 1 file changed, 5 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/textual/default.nix b/pkgs/development/python-modules/textual/default.nix
index 20d04b0a03b1..4dfe95cadb03 100644
--- a/pkgs/development/python-modules/textual/default.nix
+++ b/pkgs/development/python-modules/textual/default.nix
@@ -29,18 +29,21 @@
 
 buildPythonPackage rec {
   pname = "textual";
-  version = "6.2.1";
+  version = "6.3.0";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "Textualize";
     repo = "textual";
     tag = "v${version}";
-    hash = "sha256-2myMafLHxJNw3EWLvlvg0wWznY6m04BOQjhYtRvYTP8=";
+    hash = "sha256-3KxSuyfczyulbpysAO8mF7wvzd+807Lj6l6g0TygBnI=";
   };
 
   build-system = [ poetry-core ];
 
+  pythonRelaxDeps = [
+    "rich"
+  ];
   dependencies = [
     markdown-it-py
     platformdirs
