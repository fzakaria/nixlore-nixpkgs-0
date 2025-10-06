From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] python313Packages.atom: modernize
Date: Mon, 06 Oct 2025 14:55:02 +0000
Message-ID: <449161.patch.38b92a78088d@nixpkgs.nixlore.dev>
In-Reply-To: <449161@nixpkgs.nixlore.dev>
References: <449161@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/449161/commits/38b92a78088d57a65b3bc48de3e54e59a9227fed
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Updated changelog URL to use src.tag for consistency.
---
 pkgs/development/python-modules/atom/default.nix | 7 ++-----
 1 file changed, 2 insertions(+), 5 deletions(-)

diff --git a/pkgs/development/python-modules/atom/default.nix b/pkgs/development/python-modules/atom/default.nix
index 66f39fa49448..549558579db5 100644
--- a/pkgs/development/python-modules/atom/default.nix
+++ b/pkgs/development/python-modules/atom/default.nix
@@ -5,7 +5,6 @@
   setuptools-scm,
   cppy,
   pytestCheckHook,
-  pythonOlder,
 }:
 
 buildPythonPackage rec {
@@ -13,8 +12,6 @@ buildPythonPackage rec {
   version = "0.12.1";
   pyproject = true;
 
-  disabled = pythonOlder "3.8";
-
   src = fetchFromGitHub {
     owner = "nucleic";
     repo = "atom";
@@ -22,7 +19,7 @@ buildPythonPackage rec {
     hash = "sha256-XFJujJrxubtdCLTr1oaM7h0LNS1Ep08f8+1tRzARBqs=";
   };
 
-  nativeBuildInputs = [ setuptools-scm ];
+  build-system = [ setuptools-scm ];
 
   buildInputs = [ cppy ];
 
@@ -37,7 +34,7 @@ buildPythonPackage rec {
   meta = with lib; {
     description = "Memory efficient Python objects";
     homepage = "https://github.com/nucleic/atom";
-    changelog = "https://github.com/nucleic/atom/releases/tag/${version}";
+    changelog = "https://github.com/nucleic/atom/releases/tag/${src.tag}";
     license = licenses.bsd3;
     maintainers = with maintainers; [ bhipple ];
   };
