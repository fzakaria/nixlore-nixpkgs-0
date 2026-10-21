From: "programmerlexi" <lexi@reyer.name>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.show-in-file-manager: fix build
Date: Wed, 21 Oct 2026 17:28:53 +0000
Message-ID: <576927.patch.da9a3bc190e8@nixpkgs.nixlore.dev>
In-Reply-To: <576927@nixpkgs.nixlore.dev>
References: <576927@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/576927/commits/da9a3bc190e831f62e9d83e46e6a17b2828216b4
X-GitHub-Login: programmerlexi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/show-in-file-manager/default.nix        | 7 ++++++-
 1 file changed, 6 insertions(+), 1 deletion(-)

diff --git a/pkgs/development/python-modules/show-in-file-manager/default.nix b/pkgs/development/python-modules/show-in-file-manager/default.nix
index b396fb9f3a99..ee0d3f5696f4 100644
--- a/pkgs/development/python-modules/show-in-file-manager/default.nix
+++ b/pkgs/development/python-modules/show-in-file-manager/default.nix
@@ -6,6 +6,8 @@
   argparse-manpage,
   setuptools,
   packaging,
+  hatchling,
+  hatch-argparse-manpage,
   pyxdg,
 }:
 
@@ -15,12 +17,15 @@ buildPythonPackage rec {
   pyproject = true;
 
   src = fetchPypi {
-    inherit pname version;
+    pname = "show_in_file_manager";
+    inherit version;
     hash = "sha256-VZtZbj5WOADPadc0zSNoJCeanYINHYQWQMXxPgBY+bY=";
   };
 
   nativeBuildInputs = [
     argparse-manpage
+    hatchling
+    hatch-argparse-manpage
     setuptools
   ];
 
