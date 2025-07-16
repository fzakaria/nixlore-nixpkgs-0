From: "sternenseemann" <sternenseemann@systemli.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/5] srcOnly: float mkDerivation args that need to be overridden into let
Date: Wed, 16 Jul 2025 22:05:45 +0000
Message-ID: <425937.patch.436339fa2e85@nixpkgs.nixlore.dev>
In-Reply-To: <425937@nixpkgs.nixlore.dev>
References: <425937@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/425937/commits/436339fa2e85e764f0b8ca9daf587f017f03e0a2
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is a refactor (to benefit later changes) that shouldn't cause any
rebuilds under any circumstances.
---
 pkgs/build-support/src-only/default.nix | 40 ++++++++++++-------------
 1 file changed, 19 insertions(+), 21 deletions(-)

diff --git a/pkgs/build-support/src-only/default.nix b/pkgs/build-support/src-only/default.nix
index d43bada43794..b077d88b0328 100644
--- a/pkgs/build-support/src-only/default.nix
+++ b/pkgs/build-support/src-only/default.nix
@@ -38,27 +38,25 @@
 attrs:
 let
   args = attrs.drvAttrs or attrs;
-  name = args.name or "${args.pname}-${args.version}";
+  argsToOverride = {
+    name = "${args.name or "${args.pname}-${args.version}"}-source";
+
+    outputs = [ "out" ];
+
+    phases = [
+      "unpackPhase"
+      "patchPhase"
+      "installPhase"
+    ];
+    separateDebugInfo = false;
+
+    dontUnpack = false;
+
+    dontInstall = false;
+    installPhase = "cp -pr --reflink=auto -- . $out";
+  };
+
   stdenv = args.stdenv or (lib.warn "srcOnly: stdenv not provided, using stdenvNoCC" stdenvNoCC);
-  drv = stdenv.mkDerivation (
-    args
-    // {
-      name = "${name}-source";
-
-      outputs = [ "out" ];
-
-      phases = [
-        "unpackPhase"
-        "patchPhase"
-        "installPhase"
-      ];
-      separateDebugInfo = false;
-
-      dontUnpack = false;
-
-      dontInstall = false;
-      installPhase = "cp -pr --reflink=auto -- . $out";
-    }
-  );
+  drv = stdenv.mkDerivation (args // argsToOverride);
 in
 lib.warnIf (args.dontUnpack or false) "srcOnly: derivation has dontUnpack set, overriding" drv
