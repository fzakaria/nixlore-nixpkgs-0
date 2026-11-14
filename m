From: "r33drichards" <57335981+r33drichards@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] lisp-modules: build file-generating systems from writable sources
Date: Sat, 14 Nov 2026 04:24:44 +0000
Message-ID: <587958.patch.54428321d70e@nixpkgs.nixlore.dev>
In-Reply-To: <587958@nixpkgs.nixlore.dev>
References: <587958@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/587958/commits/54428321d70e08d0d3210b1c7a89688508ea1100
X-GitHub-Login: r33drichards
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Register the unpacked source tree before dependencies for affected systems, so CFFI tests, documentation, and CI generators can write relative to their ASDF source directories without modifying the store. Keep the default source registry unchanged for other packages.

Assisted-by: OpenAI Codex (GPT-6)
---
 pkgs/development/lisp-modules/ql.nix | 23 +++++++++++++++++++++++
 1 file changed, 23 insertions(+)

diff --git a/pkgs/development/lisp-modules/ql.nix b/pkgs/development/lisp-modules/ql.nix
index 1b29065a45e2..bb2bae9579c8 100644
--- a/pkgs/development/lisp-modules/ql.nix
+++ b/pkgs/development/lisp-modules/ql.nix
@@ -10,6 +10,16 @@ let
 
   # FIXME: automatically add nativeLibs based on conditions signalled
 
+  # Some systems generate files relative to their ASDF source directory.
+  # Register the unpacked sources first so those writes stay in the build tree.
+  withWritableSources =
+    package:
+    package.overrideLispAttrs (o: {
+      preBuild = (o.preBuild or "") + ''
+        export CL_SOURCE_REGISTRY="$(pwd)//:$CL_SOURCE_REGISTRY"
+      '';
+    });
+
   overrides = (
     self: super: {
       cl_plus_ssl = super.cl_plus_ssl.overrideLispAttrs (o: {
@@ -338,6 +348,19 @@ let
       vk = super.vk.overrideLispAttrs (o: {
         nativeLibs = [ pkgs.vulkan-loader ];
       });
+      cffi-tests = withWritableSources super.cffi-tests;
+      cl-geocode = withWritableSources super.cl-geocode;
+      cl-brewer-ci = withWritableSources super.cl-brewer-ci;
+      _40ants-logging-ci = withWritableSources super._40ants-logging-ci;
+      cl-gendoc-docs = withWritableSources super.cl-gendoc-docs;
+      checkl-docs = withWritableSources super.checkl-docs;
+      _40ants-doc-plantuml-ci = withWritableSources super._40ants-doc-plantuml-ci;
+      _40ants-plantuml-ci = withWritableSources super._40ants-plantuml-ci;
+      _40ants-routes-ci = withWritableSources super._40ants-routes-ci;
+      _40ants-slynk-ci = withWritableSources super._40ants-slynk-ci;
+      cl-info-ci = withWritableSources super.cl-info-ci;
+      cl-prevalence-ci = withWritableSources super.cl-prevalence-ci;
+      cl-plus-ssl-osx-fix-ci = withWritableSources super.cl-plus-ssl-osx-fix-ci;
       _3d-math = super._3d-math.overrideLispAttrs (o: {
         flags = o.flags ++ (if o.program == "sbcl" then [ "--dynamic-space-size 4096" ] else [ ]);
       });
