From: "Guy Chronister" <guychronister@outlook.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] steamback: 0.3.6 -> 1.1.2-unstable-2025-11-12
Date: Sun, 28 Sep 2025 18:22:17 +0000
Message-ID: <446958.patch.b10e6ec819ce@nixpkgs.nixlore.dev>
In-Reply-To: <446958@nixpkgs.nixlore.dev>
References: <446958@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/446958/commits/b10e6ec819ceb6495bb7d059119e2e1715db9504
X-GitHub-Login: guylamar2006
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/st/steamback/package.nix | 14 ++++++++------
 1 file changed, 8 insertions(+), 6 deletions(-)

diff --git a/pkgs/by-name/st/steamback/package.nix b/pkgs/by-name/st/steamback/package.nix
index f7ad855ab86d..222c3dfe4c8d 100644
--- a/pkgs/by-name/st/steamback/package.nix
+++ b/pkgs/by-name/st/steamback/package.nix
@@ -1,21 +1,23 @@
 {
   lib,
   python3Packages,
-  fetchPypi,
+  fetchFromGitHub,
 }:
 
 python3Packages.buildPythonApplication (finalAttrs: {
   pname = "steamback";
-  version = "0.3.6";
+  version = "1.1.2-unstable-2025-11-12";
   pyproject = true;
 
-  src = fetchPypi {
-    inherit (finalAttrs) pname version;
-    hash = "sha256-hvMPSxIfwwQqo80JCpYhcbVY4kXs5jWtjjafVSMrw6o=";
+  src = fetchFromGitHub {
+    owner = "geeksville";
+    repo = "steamback";
+    rev = "c059ee3a3a0fe7bac8865224392ef6e70f9ea84c";
+    hash = "sha256-APn0KRPIVlhASQofaTtorJrdqiCw+CwzYkORhaRNQ6s=";
   };
 
   build-system = with python3Packages; [
-    setuptools
+    poetry-core
     setuptools-scm
     wheel
   ];
