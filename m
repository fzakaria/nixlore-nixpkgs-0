From: "Stefan Frijters" <sfrijters@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/4] nukeReferences: use replaceVars instead of substituteAll
Date: Wed, 28 Jan 2026 16:21:10 +0000
Message-ID: <484772.patch.e8ab5d7699f9@nixpkgs.nixlore.dev>
In-Reply-To: <484772@nixpkgs.nixlore.dev>
References: <484772@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/484772/commits/e8ab5d7699f94bc294afaa6f1f3f862c52997451
X-GitHub-Login: SFrijters
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../build-support/nuke-references/default.nix | 25 +++++++++----------
 1 file changed, 12 insertions(+), 13 deletions(-)

diff --git a/pkgs/build-support/nuke-references/default.nix b/pkgs/build-support/nuke-references/default.nix
index 13f2061b5aa8..de073598380f 100644
--- a/pkgs/build-support/nuke-references/default.nix
+++ b/pkgs/build-support/nuke-references/default.nix
@@ -8,9 +8,19 @@
   stdenvNoCC,
   perl,
   signingUtils,
+  replaceVars,
   shell ? stdenvNoCC.shell,
 }:
-
+let
+  nuke-refs = replaceVars ./nuke-refs.sh {
+    inherit perl; # FIXME: get rid of perl dependency.
+    inherit (builtins) storeDir;
+    shell = lib.getBin shell + (shell.shellPath or "");
+    signingUtils = lib.optionalString (
+      stdenvNoCC.targetPlatform.isDarwin && stdenvNoCC.targetPlatform.isAarch64
+    ) signingUtils;
+  };
+in
 stdenvNoCC.mkDerivation {
   name = "nuke-references";
 
@@ -22,19 +32,8 @@ stdenvNoCC.mkDerivation {
 
   installPhase = ''
     mkdir -p $out/bin
-    substituteAll ${./nuke-refs.sh} $out/bin/nuke-refs
-    chmod a+x $out/bin/nuke-refs
+    install -Dm755 ${nuke-refs} $out/bin/nuke-refs
   '';
 
-  # FIXME: get rid of perl dependency.
-  env = {
-    inherit perl;
-    inherit (builtins) storeDir;
-    shell = lib.getBin shell + (shell.shellPath or "");
-    signingUtils = lib.optionalString (
-      stdenvNoCC.targetPlatform.isDarwin && stdenvNoCC.targetPlatform.isAarch64
-    ) signingUtils;
-  };
-
   meta.mainProgram = "nuke-refs";
 }
