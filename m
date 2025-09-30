From: "David McFarland" <corngood@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 070/100] libxml2: fix cygwin build
Date: Tue, 30 Sep 2025 16:24:44 +0000
Message-ID: <447520.patch.6801b7683165@nixpkgs.nixlore.dev>
In-Reply-To: <447520@nixpkgs.nixlore.dev>
References: <447520@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/447520/commits/6801b7683165bf3aeedeeb04f562ad82702d3504
X-GitHub-Login: corngood
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/libraries/libxml2/common.nix        |  2 +-
 .../libraries/libxml2/fix-cygwin-build.patch         | 12 ++++++++++++
 2 files changed, 13 insertions(+), 1 deletion(-)
 create mode 100644 pkgs/development/libraries/libxml2/fix-cygwin-build.patch

diff --git a/pkgs/development/libraries/libxml2/common.nix b/pkgs/development/libraries/libxml2/common.nix
index bc43cfd9d6e3..48a9cf7e1bd7 100644
--- a/pkgs/development/libraries/libxml2/common.nix
+++ b/pkgs/development/libraries/libxml2/common.nix
@@ -49,7 +49,7 @@ stdenv'.mkDerivation (finalAttrs: {
   ++ lib.optional (enableStatic && enableShared) "static";
   outputMan = "bin";
 
-  patches = [ ] ++ extraPatches;
+  patches = [ ] ++ lib.optional stdenv.hostPlatform.isCygwin ./fix-cygwin-build.patch ++ extraPatches;
 
   strictDeps = true;
 
diff --git a/pkgs/development/libraries/libxml2/fix-cygwin-build.patch b/pkgs/development/libraries/libxml2/fix-cygwin-build.patch
new file mode 100644
index 000000000000..a1905964c082
--- /dev/null
+++ b/pkgs/development/libraries/libxml2/fix-cygwin-build.patch
@@ -0,0 +1,12 @@
+diff --git a/globals.c b/globals.c
+index e0b05a2..546c8be 100644
+--- a/globals.c
++++ b/globals.c
+@@ -347,6 +347,7 @@ const xmlSAXLocator xmlDefaultSAXLocator = {
+  *
+  * Default old SAX v1 handler for HTML, builds the DOM tree
+  */
++XMLPUBVAR const xmlSAXHandlerV1 htmlDefaultSAXHandler;
+ const xmlSAXHandlerV1 htmlDefaultSAXHandler = {
+     xmlSAX2InternalSubset,
+     NULL,
