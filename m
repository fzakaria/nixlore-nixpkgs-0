From: "Eman Resu" <78693624+quatquatt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 04/10] stdenv/check-meta: check config before checking meta outputs
Date: Tue, 28 Apr 2026 18:10:55 +0000
Message-ID: <514492.patch.1d12e66bc2bd@nixpkgs.nixlore.dev>
In-Reply-To: <514492@nixpkgs.nixlore.dev>
References: <514492@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/514492/commits/1d12e66bc2bd4f7074051c4138e08aea89052ef2
X-GitHub-Login: llakala
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/stdenv/generic/check-meta.nix | 15 ++++++---------
 1 file changed, 6 insertions(+), 9 deletions(-)

diff --git a/pkgs/stdenv/generic/check-meta.nix b/pkgs/stdenv/generic/check-meta.nix
index d2c6c74b293e..d219cf47e28b 100644
--- a/pkgs/stdenv/generic/check-meta.nix
+++ b/pkgs/stdenv/generic/check-meta.nix
@@ -392,14 +392,11 @@ let
   metaInvalid = meta: !metaType.verify meta;
 
   checkOutputsToInstall =
-    if checkMeta then
-      attrs:
-      let
-        actualOutputs = attrs.outputs or [ "out" ];
-      in
-      any (output: !elem output actualOutputs) (attrs.meta.outputsToInstall or [ ])
-    else
-      attrs: false;
+    attrs:
+    let
+      actualOutputs = attrs.outputs or [ "out" ];
+    in
+    any (output: !elem output actualOutputs) (attrs.meta.outputsToInstall or [ ]);
 
   # Check if a derivation is valid, that is whether it passes checks for
   # e.g brokenness or license.
@@ -423,7 +420,7 @@ let
       }
 
     # --- Put checks that cannot be ignored here ---
-    else if checkOutputsToInstall attrs then
+    else if checkMeta && checkOutputsToInstall attrs then
       {
         reason = "broken-outputs";
         msg = "has invalid meta.outputsToInstall";
