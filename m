From: "Guy Chronister" <guychronister@outlook.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 01/13] google-cloud-sdk.components: fix sema-unused-def-lambda-witharg-formal warnings
Date: Tue, 19 May 2026 13:12:14 +0000
Message-ID: <521940.patch.0cbeb36896cf@nixpkgs.nixlore.dev>
In-Reply-To: <521940@nixpkgs.nixlore.dev>
References: <521940@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/521940/commits/0cbeb36896cfacd2b1153841d5d6a890c4e071cd
X-GitHub-Login: guylamar2006
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

- fix build error from permissions while unpacking archive
- fix platform filtering

Assisted-by: Gemini 3.1 Pro
---
 .../go/google-cloud-sdk/components.nix        | 28 +++++++++++++++++--
 1 file changed, 25 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/go/google-cloud-sdk/components.nix b/pkgs/by-name/go/google-cloud-sdk/components.nix
index 45a2e619cb7f..14b467fee957 100644
--- a/pkgs/by-name/go/google-cloud-sdk/components.nix
+++ b/pkgs/by-name/go/google-cloud-sdk/components.nix
@@ -67,6 +67,26 @@ let
       version,
       ...
     }:
+    let
+      # Filter out components that don't support the current host platform
+      # BEFORE converting to an attribute set to prevent cross-OS overwrites.
+      isSupported =
+        component:
+        let
+          architectures = builtins.filter (arch: builtins.elem arch allArches) (
+            lib.attrByPath [ "platform" "architectures" ] allArches component
+          );
+          operating_systems = builtins.filter (os: builtins.elem os (builtins.attrNames oses)) (
+            lib.attrByPath [ "platform" "operating_systems" ] (builtins.attrNames oses) component
+          );
+          platforms =
+            if !(lib.hasAttr "platform" component) || component.platform == { } then
+              lib.platforms.all
+            else
+              builtins.concatMap (arch: map (os: toNixPlatform arch os) operating_systems) architectures;
+        in
+        lib.meta.availableOn stdenv.hostPlatform { meta = { inherit platforms; }; };
+    in
     lib.fix (
       self:
       builtins.listToAttrs (
@@ -80,7 +100,7 @@ let
               version
               ;
           };
-        }) components
+        }) (builtins.filter isSupported components)
       )
     );
 
@@ -92,9 +112,8 @@ let
     # This component's snapshot
     {
       component,
-      revision,
       schema_version,
-      version,
+      ...
     }@attrs:
     let
       baseUrl = dirOf schema_version.url;
@@ -160,6 +179,9 @@ let
         if [ ! -z "$src" ]; then
           tar -xf $src -C $out/google-cloud-sdk/
 
+        # Fix permissions because dontUnpack = true bypasses Nix's standard chmod
+          chmod -R u+rwX $out/google-cloud-sdk/
+
           # If the source has binaries, link them to `$out/bin`
           if [ -d "$out/google-cloud-sdk/bin" ]; then
             mkdir $out/bin
