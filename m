From: "Scrumplex" <Scrumplex@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] pyrra: init at 0.9.3
Date: Mon, 16 Feb 2026 15:38:33 +0000
Message-ID: <485430.c3909139660@nixpkgs.nixlore.dev>
In-Reply-To: <485430@nixpkgs.nixlore.dev>
References: <485430@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/485430#issuecomment-3909139660
X-GitHub-Login: Scrumplex
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I noticed that you reverted the changes requested by the previous reviewer (adding `ui` as an attribute to the derivation itself). For `nix-update` to utilise the subpackage feature, it has to be there.

I prepared a patch that uses the `finalAttrs`-pattern to achieve this:

```diff
diff --git a/pkgs/by-name/py/pyrra/package.nix b/pkgs/by-name/py/pyrra/package.nix
index 9bb93089d4e6..dd4cf5ce927e 100644
--- a/pkgs/by-name/py/pyrra/package.nix
+++ b/pkgs/by-name/py/pyrra/package.nix
@@ -6,22 +6,24 @@
   nix-update-script,
 }:
 
-let
+buildGoModule (finalAttrs: {
   pname = "pyrra";
   version = "0.9.3";
 
-  pyrraSrc = fetchFromGitHub {
+  src = fetchFromGitHub {
     owner = "pyrra-dev";
     repo = "pyrra";
-    tag = "v${version}";
+    tag = "v${finalAttrs.version}";
     hash = "sha256-3eEnwS3nnDuIYfZCDUrWFeNmAHEGWtpxtSVoI+XIMVM=";
   };
 
+  vendorHash = "sha256-E2/OrAC2Wkv7OYPjs9ROE1RL4UUXYTByJZRY1qZB3gE=";
+
   ui = buildNpmPackage {
-    inherit version;
+    pname = "${finalAttrs.pname}-ui";
+    inherit (finalAttrs) version;
 
-    pname = "pyrra-ui";
-    src = "${pyrraSrc}/ui";
+    src = "${finalAttrs.src}/ui";
 
     npmDepsHash = "sha256-1KSkYUIJy6uci+Cy2q4dXO2PGpnwKcXQmWaWmpjPneA=";
 
@@ -32,21 +34,10 @@ let
       runHook postInstall
     '';
   };
-in
-buildGoModule {
-  inherit
-    pname
-    version
-    pyrraSrc
-    ui
-    ;
-
-  src = pyrraSrc;
-  vendorHash = "sha256-E2/OrAC2Wkv7OYPjs9ROE1RL4UUXYTByJZRY1qZB3gE=";
 
   preBuild = ''
     mkdir -p ui/build
-    cp -r ${ui}/share/pyrra/ui/* ui/build
+    cp -r ${finalAttrs.ui}/share/pyrra/ui/* ui/build
   '';
 
   passthru.updateScript = nix-update-script {
@@ -60,7 +51,7 @@ buildGoModule {
     mainProgram = "pyrra";
     description = "Making SLOs with Prometheus manageable, accessible, and easy to use for everyone!";
     homepage = "https://github.com/pyrra-dev/pyrra";
-    changelog = "https://github.com/pyrra-dev/pyrra/releases/tag/v${version}";
+    changelog = "https://github.com/pyrra-dev/pyrra/releases/tag/v${finalAttrs.version}";
     license = lib.licenses.asl20;
     platforms = lib.platforms.linux;
     maintainers = with lib.maintainers; [
@@ -68,4 +59,4 @@ buildGoModule {
       numbleroot
     ];
   };
-}
+})
```
