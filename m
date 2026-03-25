From: "isabelroses" <isabelroses@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] oscgoesbrrr: init at 2.1.20
Date: Wed, 25 Mar 2026 16:03:01 +0000
Message-ID: <501153.rc2989318962@nixpkgs.nixlore.dev>
In-Reply-To: <501153.rc2971687727@nixpkgs.nixlore.dev>
References: <501153@nixpkgs.nixlore.dev> <501153.rc2971687727@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/501153#discussion_r2989318962
X-GitHub-Login: isabelroses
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

seems to work perfectly fine like this

```diff
diff --git i/pkgs/by-name/os/oscgoesbrrr/package.nix w/pkgs/by-name/os/oscgoesbrrr/package.nix
index 4e7a6d33f5a6..c68d457f5ef0 100644
--- i/pkgs/by-name/os/oscgoesbrrr/package.nix
+++ w/pkgs/by-name/os/oscgoesbrrr/package.nix
@@ -12,24 +12,22 @@
   pnpmConfigHook,
   pnpm_10,
   electron_40,
-
-  nodejs ? nodejs_24,
-  pnpm ? pnpm_10.override { nodejs = nodejs; },
-  electron ? electron_40,
+  nix-update-script,
 }:
-
 let
-  sources = import ./sources.nix;
+  nodejs = nodejs_24;
+  pnpm = pnpm_10.override { inherit nodejs; };
+  electron = electron_40;
 in
 stdenv.mkDerivation (finalAttrs: {
   pname = "oscgoesbrrr";
-  version = "2.1.13";
+  version = "2.1.14";
 
   src = fetchFromGitHub {
     owner = "OscToys";
     repo = "OscGoesBrrr";
     tag = "v${finalAttrs.version}";
-    inherit (sources.src) hash;
+    hash = "sha256-cH+sSMhQpofCxH+JqZEcoCe4s+Y3C1HxUQwv0EcQKvQ=";
   };
 
   patches = [
@@ -54,7 +52,7 @@ stdenv.mkDerivation (finalAttrs: {
   pnpmDeps = fetchPnpmDeps {
     inherit (finalAttrs) pname version src;
     inherit pnpm;
-    inherit (sources.pnpmDeps) hash;
+    hash = "sha256-bUdHtHBDC/W1Gjp6By+5Q4d1+7THntLT7JszvbnP+HQ=";
     fetcherVersion = 3;
   };
 
@@ -110,7 +108,7 @@ stdenv.mkDerivation (finalAttrs: {
     sed -i "s|Exec=OscGoesBrrr|Exec=$out/bin/OscGoesBrrr|" $out/share/applications/oscgoesbrrr.desktop
   '';
 
-  passthru.updateScript = ./update.sh;
+  passthru.updateScript = nix-update-script { };
 
   meta = {
     description = "Graphical OSC haptic control dashboard for VRChat";
```
