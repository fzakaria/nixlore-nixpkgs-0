From: =?utf-8?q?Sandro_J=C3=A4ckel?= <sandro.jaeckel@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] mitmproxy: unpinn all dependencies
Date: Fri, 24 Jul 2026 21:42:16 +0000
Message-ID: <545405.patch.eb7e56fe88c5@nixpkgs.nixlore.dev>
In-Reply-To: <545405@nixpkgs.nixlore.dev>
References: <545405@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/545405/commits/eb7e56fe88c5ff359dac98d2a86587820d2a3740
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/mitmproxy/default.nix         | 16 ++--------------
 1 file changed, 2 insertions(+), 14 deletions(-)

diff --git a/pkgs/development/python-modules/mitmproxy/default.nix b/pkgs/development/python-modules/mitmproxy/default.nix
index 3f5407613d6e..26a965bb66c3 100644
--- a/pkgs/development/python-modules/mitmproxy/default.nix
+++ b/pkgs/development/python-modules/mitmproxy/default.nix
@@ -50,20 +50,8 @@ buildPythonPackage rec {
     hash = "sha256-YgM8GjWmWKxOZcahR3+9XO2Xyfu9v8rNgxKn/2oL35Y=";
   };
 
-  pythonRelaxDeps = [
-    # requested by maintainer
-    "brotli"
-    # just keep those
-    "typing-extensions"
-
-    "asgiref"
-    "cryptography"
-    "pyparsing"
-    "ruamel.yaml"
-    "tornado"
-    "urwid"
-    "wsproto"
-  ];
+  # pins many dependencies way to strict
+  pythonRelaxDeps = true;
 
   build-system = [ setuptools ];
 
