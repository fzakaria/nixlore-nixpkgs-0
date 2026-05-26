From: "LazyStability" <LazilyStable@proton.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/4] pass: Refuse building unsupported passage extension
Date: Tue, 26 May 2026 11:32:06 +0000
Message-ID: <524417.patch.41133bda7881@nixpkgs.nixlore.dev>
In-Reply-To: <524417@nixpkgs.nixlore.dev>
References: <524417@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/524417/commits/41133bda78815c52b6a2a90dc3050e3279e2b208
X-GitHub-Login: LazyStability
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Not all extensions support using passage yet, so in order to avoid
silent failure for the user we break the package.
---
 pkgs/by-name/pa/pass/package.nix    | 16 ++++++++++++++--
 pkgs/by-name/pa/passage/package.nix | 16 +++++++++++++++-
 2 files changed, 29 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/pa/pass/package.nix b/pkgs/by-name/pa/pass/package.nix
index bf435e5bebe3..1db7c8793b8f 100644
--- a/pkgs/by-name/pa/pass/package.nix
+++ b/pkgs/by-name/pa/pass/package.nix
@@ -46,13 +46,25 @@ let
   passExtensions = import ./extensions { inherit pkgs; };
 
   env = lib.makeOverridable (
-    { pass }:
+    {
+      pass,
+      brokenExtensions ? [ ],
+    }:
     extensions:
     let
       selected = [
         pass
       ]
-      ++ extensions passExtensions
+      # Mark extensions who don't support passage as broken for now
+      ++ extensions (
+        lib.mapAttrs (
+          extensionName: extensionDerivation:
+          if (lib.lists.elem extensionName brokenExtensions) then
+            extensionDerivation.overrideAttrs (prev: final: { meta.broken = true; })
+          else
+            extensionDerivation
+        ) passExtensions
+      )
       ++ lib.optional tombPluginSupport passExtensions.tomb;
     in
     buildEnv {
diff --git a/pkgs/by-name/pa/passage/package.nix b/pkgs/by-name/pa/passage/package.nix
index 8bde8336b884..e12e50544994 100644
--- a/pkgs/by-name/pa/passage/package.nix
+++ b/pkgs/by-name/pa/passage/package.nix
@@ -20,7 +20,18 @@
   # or store password by its name. Most users would want this dependency.
   tree ? null,
 }:
+let
+  extensionsNotSupportinPassage = [
+    "pass-audit"
+    "pass-checkup"
+    "pass-import"
+    "pass-tomb"
+    "pass-update"
+    "pass-genphrase"
+    "pass-file"
+  ];
 
+in
 stdenv.mkDerivation (finalAttrs: {
   pname = "passage";
   version = "1.7.4a2";
@@ -80,7 +91,10 @@ stdenv.mkDerivation (finalAttrs: {
     "WITH_ALLCOMP=yes"
   ];
   passthru = {
-    withExtensions = pass.withExtensions.override { pass = passage; };
+    withExtensions = pass.withExtensions.override {
+      pass = passage;
+      brokenExtensions = extensionsNotSupportinPassage;
+    };
   };
 
   meta = {
