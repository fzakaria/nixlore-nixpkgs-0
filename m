From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] python3Packages.mkdocs-rss-plugin: add missing build input
Date: Mon, 02 Mar 2026 09:12:00 +0000
Message-ID: <495756.patch.bf90323cd0ce@nixpkgs.nixlore.dev>
In-Reply-To: <495756@nixpkgs.nixlore.dev>
References: <495756@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/495756/commits/bf90323cd0ce0322de893899dd6eda0f586c6855
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/mkdocs-rss-plugin/default.nix            | 6 +++++-
 1 file changed, 5 insertions(+), 1 deletion(-)

diff --git a/pkgs/development/python-modules/mkdocs-rss-plugin/default.nix b/pkgs/development/python-modules/mkdocs-rss-plugin/default.nix
index 8681e1697c13..42143e4736bb 100644
--- a/pkgs/development/python-modules/mkdocs-rss-plugin/default.nix
+++ b/pkgs/development/python-modules/mkdocs-rss-plugin/default.nix
@@ -10,6 +10,7 @@
   pytest-cov-stub,
   pytestCheckHook,
   setuptools,
+  setuptools-scm,
   validator-collection,
 }:
 
@@ -25,7 +26,10 @@ buildPythonPackage rec {
     hash = "sha256-rUMjS0+895SsU7qNckLL3BprUQa/3lJDjpwhMkF0jYg=";
   };
 
-  build-system = [ setuptools ];
+  build-system = [
+    setuptools
+    setuptools-scm
+  ];
 
   dependencies = [
     cachecontrol
