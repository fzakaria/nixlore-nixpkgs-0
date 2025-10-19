From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] python313Packages.mdformat-footnote: modernize
Date: Sun, 19 Oct 2025 08:12:11 +0000
Message-ID: <453462.patch.9807347d5b2b@nixpkgs.nixlore.dev>
In-Reply-To: <453462@nixpkgs.nixlore.dev>
References: <453462@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/453462/commits/9807347d5b2b96707bc4b9ba4abce88238a14bda
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Removed restriction on Python version for mdformat-footnote package.
---
 pkgs/development/python-modules/mdformat-footnote/default.nix | 4 +---
 1 file changed, 1 insertion(+), 3 deletions(-)

diff --git a/pkgs/development/python-modules/mdformat-footnote/default.nix b/pkgs/development/python-modules/mdformat-footnote/default.nix
index cf9be4d3d0dd..2c153dc363d8 100644
--- a/pkgs/development/python-modules/mdformat-footnote/default.nix
+++ b/pkgs/development/python-modules/mdformat-footnote/default.nix
@@ -5,7 +5,6 @@
   flit-core,
   mdformat,
   mdit-py-plugins,
-  pythonOlder,
 }:
 
 buildPythonPackage rec {
@@ -13,8 +12,6 @@ buildPythonPackage rec {
   version = "0.1.2";
   pyproject = true;
 
-  disabled = pythonOlder "3.7";
-
   src = fetchFromGitHub {
     owner = "executablebooks";
     repo = "mdformat-footnote";
@@ -34,6 +31,7 @@ buildPythonPackage rec {
   meta = with lib; {
     description = "Footnote format addition for mdformat";
     homepage = "https://github.com/executablebooks/mdformat-footnote";
+    changelog = "https://github.com/executablebooks/mdformat-footnote/releases/tag/${src.tag}";
     license = licenses.mit;
     maintainers = with maintainers; [ aldoborrero ];
   };
