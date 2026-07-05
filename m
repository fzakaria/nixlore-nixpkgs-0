From: =?utf-8?q?Sandro_J=C3=A4ckel?= <sandro.jaeckel@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] mediagoblin: migrate to pyproject = true, fix dependencies
Date: Sun, 05 Jul 2026 15:27:33 +0000
Message-ID: <538703.patch.3c6d69ac3a8a@nixpkgs.nixlore.dev>
In-Reply-To: <538703@nixpkgs.nixlore.dev>
References: <538703@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/538703/commits/3c6d69ac3a8a9baba52790bd0ae52da62a0c62a1
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/me/mediagoblin/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/me/mediagoblin/package.nix b/pkgs/by-name/me/mediagoblin/package.nix
index 891df2daecd3..01b89709d939 100644
--- a/pkgs/by-name/me/mediagoblin/package.nix
+++ b/pkgs/by-name/me/mediagoblin/package.nix
@@ -36,9 +36,9 @@ let
   };
 in
 python.pkgs.buildPythonApplication rec {
-  format = "setuptools";
   pname = "mediagoblin";
   inherit version src;
+  pyproject = true;
 
   postPatch = ''
     # https://git.sr.ht/~mediagoblin/mediagoblin/tree/bf61d38df21748aadb480c53fdd928647285e35f/item/.guix/modules/mediagoblin-package.scm#L60-62
@@ -58,7 +58,7 @@ python.pkgs.buildPythonApplication rec {
   ];
 
   build-system = with python.pkgs; [
-    setuptools
+    setuptools_80
   ];
 
   dependencies = with python.pkgs; [
