From: "juuyokka" <juuyokka@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] oscgoesbrrr: init at 2.1.20
Date: Wed, 25 Mar 2026 15:01:19 +0000
Message-ID: <501153.rc2988854057@nixpkgs.nixlore.dev>
In-Reply-To: <501153.rc2971687727@nixpkgs.nixlore.dev>
References: <501153@nixpkgs.nixlore.dev> <501153.rc2971687727@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/501153#discussion_r2988854057
X-GitHub-Login: juuyokka
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/os/oscgoesbrrr/package.nix b/pkgs/by-name/os/oscgoesbrrr/package.nix
> @@ -0,0 +1,127 @@
> [...]
> +    runHook postInstall
> +  '';
> +
> +  postFixup = ''
> +    sed -i "s|Exec=OscGoesBrrr|Exec=$out/bin/OscGoesBrrr|" $out/share/applications/oscgoesbrrr.desktop
> +  '';
> +
> +  passthru.updateScript = ./update.sh;

Here's what I'm working with. I've tried putting it in the `let...in` block and I ran into the same error.
```diff
diff --git a/pkgs/by-name/os/oscgoesbrrr/package.nix b/pkgs/by-name/os/oscgoesbrrr/package.nix
index 4e7a6d33f..9c4424a48 100644
--- a/pkgs/by-name/os/oscgoesbrrr/package.nix
+++ b/pkgs/by-name/os/oscgoesbrrr/package.nix
@@ -3,6 +3,7 @@
   stdenv,
   fetchFromGitHub,
   fetchPnpmDeps,
+  nix-update-script,
   copyDesktopItems,
   makeDesktopItem,
   makeWrapper,
@@ -12,18 +13,18 @@
   pnpmConfigHook,
   pnpm_10,
   electron_40,
-
-  nodejs ? nodejs_24,
-  pnpm ? pnpm_10.override { nodejs = nodejs; },
-  electron ? electron_40,
 }:

 let
   sources = import ./sources.nix;
+
+  nodejs = nodejs_24;
+  pnpm = pnpm_10.override { nodejs = nodejs; };
+  electron = electron_40;
 in
 stdenv.mkDerivation (finalAttrs: {
   pname = "oscgoesbrrr";
-  version = "2.1.13";
+  inherit (sources.src) version;

   src = fetchFromGitHub {
     owner = "OscToys";
@@ -32,6 +33,13 @@ stdenv.mkDerivation (finalAttrs: {
     inherit (sources.src) hash;
   };

+  pnpmDeps = fetchPnpmDeps {
+    inherit (finalAttrs) pname version src;
+    inherit pnpm;
+    inherit (sources.pnpmDeps) hash;
+    fetcherVersion = 3;
+  };
+
   patches = [
     (replaceVars ./10-hardcode-versions.patch {
       OGB_VERSION = finalAttrs.version;
@@ -49,14 +57,7 @@ stdenv.mkDerivation (finalAttrs: {
     iconConvTools
   ];

-  buildInputs = [ electron_40 ];
-
-  pnpmDeps = fetchPnpmDeps {
-    inherit (finalAttrs) pname version src;
-    inherit pnpm;
-    inherit (sources.pnpmDeps) hash;
-    fetcherVersion = 3;
-  };
+  buildInputs = [ electron ];

   desktopItems = [
     (makeDesktopItem {
@@ -110,7 +111,17 @@ stdenv.mkDerivation (finalAttrs: {
     sed -i "s|Exec=OscGoesBrrr|Exec=$out/bin/OscGoesBrrr|" $out/share/applications/oscgoesbrrr.desktop
   '';

-  passthru.updateScript = ./update.sh;
+  passthru = {
+    inherit (finalAttrs) pnpmDeps;
+    updateScript = nix-update-script {
+      extraArgs = [
+        "--override-filename"
+        "pkgs/by-name/os/oscgoesbrrr/sources.nix"
+        "--subpackage"
+        "pnpmDeps"
+      ];
+    };
+  };

   meta = {
     description = "Graphical OSC haptic control dashboard for VRChat";
diff --git a/pkgs/by-name/os/oscgoesbrrr/sources.nix b/pkgs/by-name/os/oscgoesbrrr/sources.nix
index ef3ee6182..b35ffebf3 100644
--- a/pkgs/by-name/os/oscgoesbrrr/sources.nix
+++ b/pkgs/by-name/os/oscgoesbrrr/sources.nix
@@ -1,6 +1,6 @@
 {
   src = {
-    rev = "v2.1.13";
+    version = "2.1.13";
     hash = "sha256-cH+sSMhQpofCxH+JqZEcoCe4s+Y3C1HxUQwv0EcQKvQ=";
   };
   pnpmDeps = {
```
