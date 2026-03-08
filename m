From: "mana-byte" <manaikilaut@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/7] sbomnix: remove pyrate-limiter_2 override
Date: Sun, 08 Mar 2026 19:44:36 +0000
Message-ID: <497999.patch.18ba36899b26@nixpkgs.nixlore.dev>
In-Reply-To: <497999@nixpkgs.nixlore.dev>
References: <497999@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/497999/commits/18ba36899b26c9996a863a66b4b8aad4236113ca
X-GitHub-Login: mana-byte
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/sb/sbomnix/package.nix | 19 ++++---------------
 1 file changed, 4 insertions(+), 15 deletions(-)

diff --git a/pkgs/by-name/sb/sbomnix/package.nix b/pkgs/by-name/sb/sbomnix/package.nix
index 1dd45df9a6d3..d444cd44d110 100644
--- a/pkgs/by-name/sb/sbomnix/package.nix
+++ b/pkgs/by-name/sb/sbomnix/package.nix
@@ -8,18 +8,7 @@
   python3,
   vulnix,
 }:
-
-let
-  python = python3.override {
-    self = python3;
-    packageOverrides = self: super: {
-      pyrate-limiter = super.pyrate-limiter_2;
-    };
-  };
-
-in
-
-python.pkgs.buildPythonApplication rec {
+python3.pkgs.buildPythonApplication rec {
   pname = "sbomnix";
   version = "1.7.4";
   pyproject = true;
@@ -42,7 +31,7 @@ python.pkgs.buildPythonApplication rec {
       lib.makeBinPath [
         git
         nix
-        python.pkgs.graphviz
+        python3.pkgs.graphviz
         nix-visualize
         vulnix
         grype
@@ -50,9 +39,9 @@ python.pkgs.buildPythonApplication rec {
     }"
   ];
 
-  build-system = [ python.pkgs.setuptools ];
+  build-system = [ python3.pkgs.setuptools ];
 
-  dependencies = with python.pkgs; [
+  dependencies = with python3.pkgs; [
     beautifulsoup4
     colorlog
     dfdiskcache
