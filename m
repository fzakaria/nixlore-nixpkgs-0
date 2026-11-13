From: "Logan Devine" <logan@zirco.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.robotframework: 7.4.2 -> 7.5.1
Date: Fri, 13 Nov 2026 16:58:37 +0000
Message-ID: <587762.patch.b1f4f00d102e@nixpkgs.nixlore.dev>
In-Reply-To: <587762@nixpkgs.nixlore.dev>
References: <587762@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/587762/commits/b1f4f00d102ed8e80e19aa19602ed950ed29cac7
X-GitHub-Login: thetayloredman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/robotframework/default.nix        | 12 ++++++++++--
 1 file changed, 10 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/robotframework/default.nix b/pkgs/development/python-modules/robotframework/default.nix
index b3abccc3e125..6ea2c9614ee1 100644
--- a/pkgs/development/python-modules/robotframework/default.nix
+++ b/pkgs/development/python-modules/robotframework/default.nix
@@ -5,21 +5,29 @@
   setuptools,
   jsonschema,
   python,
+  pyyaml,
+  markdown,
+  docutils,
 }:
 
 buildPythonPackage rec {
   pname = "robotframework";
-  version = "7.4.2";
+  version = "7.5.1";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "robotframework";
     repo = "robotframework";
     tag = "v${version}";
-    hash = "sha256-SSjVrbe3uBqCMEUYjrk2lxHpxzdU6QK2xvEFszhT6lc=";
+    hash = "sha256-z7qJy7sUqTIIjz6nMNiCl2cBAeqsfU/O32YceryNRpY=";
   };
 
   build-system = [ setuptools ];
+  dependencies = [
+    pyyaml
+    markdown
+    docutils
+  ];
 
   nativeCheckInputs = [ jsonschema ];
 
