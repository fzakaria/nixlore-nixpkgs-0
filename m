From: "zowoq" <59103226+zowoq@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.deploykit: 1.1.1 -> 1.2.0
Date: Sat, 15 Nov 2025 23:29:27 +0000
Message-ID: <462081.patch.3607b142151a@nixpkgs.nixlore.dev>
In-Reply-To: <462081@nixpkgs.nixlore.dev>
References: <462081@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/462081/commits/3607b142151a59e19556cfc5ccc171be4ddc02c1
X-GitHub-Login: zowoq
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/numtide/deploykit/compare/1.1.1...1.2.0

Changelog: https://github.com/numtide/deploykit/releases/tag/1.2.0
---
 pkgs/development/python-modules/deploykit/default.nix | 10 +++++-----
 1 file changed, 5 insertions(+), 5 deletions(-)

diff --git a/pkgs/development/python-modules/deploykit/default.nix b/pkgs/development/python-modules/deploykit/default.nix
index 1d45fe591624..74f3ab531bd0 100644
--- a/pkgs/development/python-modules/deploykit/default.nix
+++ b/pkgs/development/python-modules/deploykit/default.nix
@@ -2,7 +2,7 @@
   lib,
   buildPythonPackage,
   fetchFromGitHub,
-  setuptools,
+  hatchling,
   bash,
   openssh,
   pytestCheckHook,
@@ -12,8 +12,8 @@
 
 buildPythonPackage rec {
   pname = "deploykit";
-  version = "1.1.1";
-  format = "setuptools";
+  version = "1.2.0";
+  pyproject = true;
 
   disabled = pythonOlder "3.8";
 
@@ -21,10 +21,10 @@ buildPythonPackage rec {
     owner = "numtide";
     repo = "deploykit";
     rev = version;
-    hash = "sha256-7PiXq1bQJ1jswLHNqCDSYZabgfp8HRuRt5YPGzd5Ej0=";
+    hash = "sha256-rHnCMXvDU7knbGivnnMkcOsAuIVbN+g6TDy03B29T5Y=";
   };
 
-  buildInputs = [ setuptools ];
+  build-system = [ hatchling ];
 
   nativeCheckInputs = [
     bash
