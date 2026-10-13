From: "Felix Buehler" <account@buehler.rocks>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.mkdocs-autolinks-plugin: fix build
Date: Tue, 13 Oct 2026 22:32:20 +0000
Message-ID: <573808.patch.6c67ccb92903@nixpkgs.nixlore.dev>
In-Reply-To: <573808@nixpkgs.nixlore.dev>
References: <573808@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/573808/commits/6c67ccb929030a5d4bff86318564a45e7d9da843
X-GitHub-Login: Stunkymonkey
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The version was set to the tag name "071", but the package metadata says 0.7.1, so pythonMetadataCheckPhase failed. Use 0.7.1 and derive the tag from it.

Assisted-by: claude-opus-5-5
---
 .../python-modules/mkdocs-autolinks-plugin/default.nix      | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/development/python-modules/mkdocs-autolinks-plugin/default.nix b/pkgs/development/python-modules/mkdocs-autolinks-plugin/default.nix
index f86288c78712..fe9af1edd7f9 100644
--- a/pkgs/development/python-modules/mkdocs-autolinks-plugin/default.nix
+++ b/pkgs/development/python-modules/mkdocs-autolinks-plugin/default.nix
@@ -8,14 +8,14 @@
 
 buildPythonPackage rec {
   pname = "mkdocs-autolinks-plugin";
-  version = "071";
+  version = "0.7.1";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "zachhannum";
     repo = "mkdocs-autolinks-plugin";
-    # The commit messages mention version 0.7.1, but the tag is v_071.
-    tag = "v_${version}";
+    # The tag for version 0.7.1 is v_071
+    tag = "v_${lib.replaceStrings [ "." ] [ "" ] version}";
     hash = "sha256-mEbuB9VwK7po1TqtJfBSkItOVlI3/W3nD2LYRHgPpTA=";
   };
 
