From: "Joachim Ernst" <joachim.ernst@helsinki-systems.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.fedora-messaging: relax jsonschema version restrictions
Date: Tue, 10 Nov 2026 16:10:00 +0000
Message-ID: <586214.patch.c4be84192c92@nixpkgs.nixlore.dev>
In-Reply-To: <586214@nixpkgs.nixlore.dev>
References: <586214@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/586214/commits/c4be84192c92107e50a1b006b6299b68135e7c49
X-GitHub-Login: helsinki-Jo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

fix for https://github.com/NixOS/nixpkgs/issues/585524
---
 .../python-modules/fedora-messaging/default.nix      | 12 ++++++++++++
 1 file changed, 12 insertions(+)

diff --git a/pkgs/development/python-modules/fedora-messaging/default.nix b/pkgs/development/python-modules/fedora-messaging/default.nix
index b7819e5edc5a..f99b64d524bb 100644
--- a/pkgs/development/python-modules/fedora-messaging/default.nix
+++ b/pkgs/development/python-modules/fedora-messaging/default.nix
@@ -6,6 +6,7 @@
 
   # build-system
   poetry-core,
+  pythonRelaxDepsHook,
 
   # dependencies
   blinker,
@@ -39,6 +40,17 @@ buildPythonPackage rec {
 
   build-system = [ poetry-core ];
 
+  nativeBuildInputs = [
+    pythonRelaxDepsHook
+  ];
+
+  pythonRelaxDeps = [
+    # python3.14-fedora-messaging> packaging._tokenizer.ParserSyntaxError: Expected matching RIGHT_PARENTHESIS for LEFT_PARENTHESIS, after version specifier
+    # python3.14-fedora-messaging>     jsonschema (>=3.2.0,<4.0.0 || >=4.0.0,<5.0.0)
+    # python3.14-fedora-messaging>                ~~~~~~~~~~~~~~~~^
+    "jsonschema"
+  ];
+
   dependencies = [
     blinker
     click
