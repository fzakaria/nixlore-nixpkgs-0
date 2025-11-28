From: =?utf-8?q?Sandro_J=C3=A4ckel?= <sandro.jaeckel@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python313Packages.mitmproxy: 12.2.0 -> 12.2.1
Date: Fri, 28 Nov 2025 16:23:31 +0000
Message-ID: <465977.patch.66842f8d697a@nixpkgs.nixlore.dev>
In-Reply-To: <465977@nixpkgs.nixlore.dev>
References: <465977@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/465977/commits/66842f8d697ac9161077c750fdf6f775132034f7
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit de49cc040b6e39b6d85abc7b98335dd487df6a8f)
---
 .../python-modules/mitmproxy/default.nix      | 21 ++++++++-----------
 1 file changed, 9 insertions(+), 12 deletions(-)

diff --git a/pkgs/development/python-modules/mitmproxy/default.nix b/pkgs/development/python-modules/mitmproxy/default.nix
index 78cc884abc32..31fc2db49508 100644
--- a/pkgs/development/python-modules/mitmproxy/default.nix
+++ b/pkgs/development/python-modules/mitmproxy/default.nix
@@ -39,29 +39,23 @@
 
 buildPythonPackage rec {
   pname = "mitmproxy";
-  version = "12.2.0";
+  version = "12.2.1";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "mitmproxy";
     repo = "mitmproxy";
     tag = "v${version}";
-    hash = "sha256-2ldebsgR0xZV4WiCLV7DBUKXZo3oE+M6cmvRbSeCSLQ=";
+    hash = "sha256-z3JJOql4JacXSeo6dRbKOaL+kLlSnpKQkeXzZdzLQJo=";
   };
 
   pythonRelaxDeps = [
-    "bcrypt"
+    "zstandard"
+
+    # requested by maintainer
     "brotli"
-    "cryptography"
-    "flask"
-    "h2"
-    "kaitaistruct"
-    "pyopenssl"
-    "pyperclip"
-    "tornado"
+    # just keep those
     "typing-extensions"
-    "urwid"
-    "zstandard"
   ];
 
   build-system = [ setuptools ];
@@ -131,6 +125,9 @@ buildPythonPackage rec {
     "test_errorcheck"
     "test_dns"
     "test_order"
+    # fails in pytest asyncio internals
+    "test_decorator"
+    "test_exception_handler"
   ];
 
   disabledTestPaths = [
