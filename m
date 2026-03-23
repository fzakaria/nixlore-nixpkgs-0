From: "claymorwan" <claymorwan@fembois.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] gradia: fix patch for blueprint-compiler 0.20.4
Date: Mon, 23 Mar 2026 21:49:14 +0000
Message-ID: <502830.patch.bffa60aeb230@nixpkgs.nixlore.dev>
In-Reply-To: <502830@nixpkgs.nixlore.dev>
References: <502830@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/502830/commits/bffa60aeb23093f689ea93d356a522009c12ad43
X-GitHub-Login: claymorwan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../0001-fix-image_stack-action-target-type.patch   | 13 +++++++++++++
 pkgs/by-name/gr/gradia/package.nix                  |  4 ++++
 2 files changed, 17 insertions(+)
 create mode 100644 pkgs/by-name/gr/gradia/0001-fix-image_stack-action-target-type.patch

diff --git a/pkgs/by-name/gr/gradia/0001-fix-image_stack-action-target-type.patch b/pkgs/by-name/gr/gradia/0001-fix-image_stack-action-target-type.patch
new file mode 100644
index 000000000000..8f5158ae756b
--- /dev/null
+++ b/pkgs/by-name/gr/gradia/0001-fix-image_stack-action-target-type.patch
@@ -0,0 +1,13 @@
+diff --git a/data/ui/image_stack.blp b/data/ui/image_stack.blp
+index 478bc8c..021388b 100644
+--- a/data/ui/image_stack.blp
++++ b/data/ui/image_stack.blp
+@@ -94,7 +94,7 @@ template $GradiaImageStack: Adw.Bin {
+                       icon-name: "sidebar-show-symbolic";
+                       tooltip-text: _("Open Sidebar");
+                       action-name: "win.sidebar-shown";
+-                      action-target: true;
++                      action-target: "true";
+                       visible: false;
+ 
+                       styles [
diff --git a/pkgs/by-name/gr/gradia/package.nix b/pkgs/by-name/gr/gradia/package.nix
index 0ac800e48813..6085a4fcd847 100644
--- a/pkgs/by-name/gr/gradia/package.nix
+++ b/pkgs/by-name/gr/gradia/package.nix
@@ -55,6 +55,10 @@ python3Packages.buildPythonApplication (finalAttrs: {
     tesseract
   ];
 
+  patches = [
+    ./0001-fix-image_stack-action-target-type.patch
+  ];
+
   postPatch = ''
     substituteInPlace meson.build \
       --replace "/app/bin/tesseract" "${lib.getExe tesseract}"
