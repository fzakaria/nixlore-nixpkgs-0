From: "mana-byte" <manaikilaut@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/7] conkeyscan: remove pyrate-limiter_2 override
Date: Sun, 08 Mar 2026 19:44:35 +0000
Message-ID: <497999.patch.308e6fd1a32b@nixpkgs.nixlore.dev>
In-Reply-To: <497999@nixpkgs.nixlore.dev>
References: <497999@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/497999/commits/308e6fd1a32b83be1fda65198e986e9488093568
X-GitHub-Login: mana-byte
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/co/conkeyscan/package.nix | 17 +++--------------
 1 file changed, 3 insertions(+), 14 deletions(-)

diff --git a/pkgs/by-name/co/conkeyscan/package.nix b/pkgs/by-name/co/conkeyscan/package.nix
index f5ccf0110e29..9128e1f7ca0a 100644
--- a/pkgs/by-name/co/conkeyscan/package.nix
+++ b/pkgs/by-name/co/conkeyscan/package.nix
@@ -4,18 +4,7 @@
   fetchFromGitHub,
   fetchpatch,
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
   pname = "conkeyscan";
   version = "1.1.0";
   pyproject = true;
@@ -41,9 +30,9 @@ python.pkgs.buildPythonApplication rec {
       --replace-fail "{{VERSION_PLACEHOLDER}}" "${version}"
   '';
 
-  build-system = with python.pkgs; [ setuptools ];
+  build-system = with python3.pkgs; [ setuptools ];
 
-  dependencies = with python.pkgs; [
+  dependencies = with python3.pkgs; [
     atlassian-python-api
     beautifulsoup4
     clize
