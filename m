From: "Pascal Dietrich" <cameo007@mintux.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] gradia: 1.12.0 -> 1.13.0
Date: Fri, 24 Apr 2026 18:27:25 +0000
Message-ID: <513139.patch.058bd2a00c43@nixpkgs.nixlore.dev>
In-Reply-To: <513139@nixpkgs.nixlore.dev>
References: <513139@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/513139/commits/058bd2a00c437e2a9d0192790b8ea6cad52c6346
X-GitHub-Login: Cameo007
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../0001-fix-image_stack-action-target-type.patch   | 13 -------------
 pkgs/by-name/gr/gradia/package.nix                  |  8 ++------
 2 files changed, 2 insertions(+), 19 deletions(-)
 delete mode 100644 pkgs/by-name/gr/gradia/0001-fix-image_stack-action-target-type.patch

diff --git a/pkgs/by-name/gr/gradia/0001-fix-image_stack-action-target-type.patch b/pkgs/by-name/gr/gradia/0001-fix-image_stack-action-target-type.patch
deleted file mode 100644
index 8f5158ae756b..000000000000
--- a/pkgs/by-name/gr/gradia/0001-fix-image_stack-action-target-type.patch
+++ /dev/null
@@ -1,13 +0,0 @@
-diff --git a/data/ui/image_stack.blp b/data/ui/image_stack.blp
-index 478bc8c..021388b 100644
---- a/data/ui/image_stack.blp
-+++ b/data/ui/image_stack.blp
-@@ -94,7 +94,7 @@ template $GradiaImageStack: Adw.Bin {
-                       icon-name: "sidebar-show-symbolic";
-                       tooltip-text: _("Open Sidebar");
-                       action-name: "win.sidebar-shown";
--                      action-target: true;
-+                      action-target: "true";
-                       visible: false;
- 
-                       styles [
diff --git a/pkgs/by-name/gr/gradia/package.nix b/pkgs/by-name/gr/gradia/package.nix
index 6085a4fcd847..1aa6761b181d 100644
--- a/pkgs/by-name/gr/gradia/package.nix
+++ b/pkgs/by-name/gr/gradia/package.nix
@@ -24,14 +24,14 @@
 }:
 python3Packages.buildPythonApplication (finalAttrs: {
   pname = "gradia";
-  version = "1.12.0";
+  version = "1.13.0";
   pyproject = false;
 
   src = fetchFromGitHub {
     owner = "AlexanderVanhee";
     repo = "Gradia";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-iYqMuqq2AmrdNMa7dkDUGg1+gCG7wL/rDEdWAPfcQnw=";
+    hash = "sha256-9gxxl59jceZZIja/fg7ygbhjcHUo4TEEnK/IzJLsRgM=";
   };
 
   nativeBuildInputs = [
@@ -55,10 +55,6 @@ python3Packages.buildPythonApplication (finalAttrs: {
     tesseract
   ];
 
-  patches = [
-    ./0001-fix-image_stack-action-target-type.patch
-  ];
-
   postPatch = ''
     substituteInPlace meson.build \
       --replace "/app/bin/tesseract" "${lib.getExe tesseract}"
