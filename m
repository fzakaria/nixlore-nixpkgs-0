From: "Stefan Frijters" <sfrijters@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/4] removeReferencesTo: use replaceVars instead of substituteAll
Date: Wed, 28 Jan 2026 16:21:11 +0000
Message-ID: <484772.patch.011ac8ec954c@nixpkgs.nixlore.dev>
In-Reply-To: <484772@nixpkgs.nixlore.dev>
References: <484772@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/484772/commits/011ac8ec954cdb59465482d0f8e0ee7cc58413e1
X-GitHub-Login: SFrijters
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Also match up flags to nukeReferences
---
 .../remove-references-to/default.nix          | 23 +++++++++++--------
 1 file changed, 13 insertions(+), 10 deletions(-)

diff --git a/pkgs/build-support/remove-references-to/default.nix b/pkgs/build-support/remove-references-to/default.nix
index 13d3eb8a78d8..d119a0d507ab 100644
--- a/pkgs/build-support/remove-references-to/default.nix
+++ b/pkgs/build-support/remove-references-to/default.nix
@@ -7,29 +7,32 @@
   lib,
   stdenvNoCC,
   signingUtils,
+  replaceVars,
   shell ? stdenvNoCC.shell,
 }:
 
+let
+  remove-references-to = replaceVars ./remove-references-to.sh {
+    inherit (builtins) storeDir;
+    shell = lib.getBin shell + (shell.shellPath or "");
+    signingUtils = lib.optionalString (
+      stdenvNoCC.targetPlatform.isDarwin && stdenvNoCC.targetPlatform.isAarch64
+    ) signingUtils;
+  };
+in
 stdenvNoCC.mkDerivation {
   name = "remove-references-to";
 
+  strictDeps = true;
+  enableParallelBuilding = true;
   dontUnpack = true;
   dontConfigure = true;
   dontBuild = true;
 
   installPhase = ''
     mkdir -p $out/bin
-    substituteAll ${./remove-references-to.sh} $out/bin/remove-references-to
-    chmod a+x $out/bin/remove-references-to
+    install -Dm755 ${remove-references-to} $out/bin/remove-references-to
   '';
 
-  env = {
-    inherit (builtins) storeDir;
-    shell = lib.getBin shell + (shell.shellPath or "");
-    signingUtils = lib.optionalString (
-      stdenvNoCC.targetPlatform.isDarwin && stdenvNoCC.targetPlatform.isAarch64
-    ) signingUtils;
-  };
-
   meta.mainProgram = "remove-references-to";
 }
