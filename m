From: "booxter" <booxter@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] podman-desktop: add passthru & improve installPhase
Date: Fri, 10 Apr 2026 23:13:50 +0000
Message-ID: <508532.rc3067105447@nixpkgs.nixlore.dev>
In-Reply-To: <508532.rc3064901259@nixpkgs.nixlore.dev>
References: <508532@nixpkgs.nixlore.dev> <508532.rc3064901259@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/508532#discussion_r3067105447
X-GitHub-Login: booxter
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/po/podman-desktop/package.nix b/pkgs/by-name/po/podman-desktop/package.nix
> @@ -28,32 +29,39 @@ stdenv.mkDerivation (finalAttrs: {
> [...]
> -      # Changing the pnpm version requires updating `pnpmDeps.hash`.
> -      extraArgs = [ "--version=skip" ];
> -    })
> -  ];
> +  passthru = {
> +    tests.version = testers.testVersion {
> +      package = finalAttrs.finalPackage;
> +      command = "HOME=$(mktemp -d) podman-desktop --version";

I mean smth like this:

```
diff --git a/pkgs/by-name/po/podman-desktop/package.nix b/pkgs/by-name/po/podman-desktop/package.nix
index 6510afe1dd28..8cb21d3efd22 100644
--- a/pkgs/by-name/po/podman-desktop/package.nix
+++ b/pkgs/by-name/po/podman-desktop/package.nix
@@ -18,7 +18,8 @@
   jq,
   gnugrep,
   podman,
-  testers,
+  versionCheckHook,
+  writableTmpDirAsHomeHook,
 }:
 
 let
@@ -30,11 +31,6 @@ stdenv.mkDerivation (finalAttrs: {
   version = "1.26.2";
 
   passthru = {
-    tests.version = testers.testVersion {
-      package = finalAttrs.finalPackage;
-      command = "HOME=$(mktemp -d) podman-desktop --version";
-    };
-
     updateScript = _experimental-update-script-combinators.sequence [
       (nix-update-script { })
       (lib.getExe (writeShellApplication {
@@ -101,6 +97,19 @@ stdenv.mkDerivation (finalAttrs: {
     darwin.autoSignDarwinBinariesHook
   ];
 
+  nativeInstallCheckInputs = [
+    versionCheckHook
+    writableTmpDirAsHomeHook
+  ];
+  doInstallCheck = true;
+  versionCheckKeepEnvironment = [ "HOME" ];
+  versionCheckProgramArg = "--version";
+  versionCheckProgram =
+    if stdenv.hostPlatform.isDarwin then
+      "${placeholder "out"}/Applications/${appName}.app/Contents/MacOS/${appName}"
+    else
+      "${placeholder "out"}/bin/podman-desktop";
+
   buildPhase = ''
     runHook preBuild
 
```

This is better because, in contrast to `passthru` tests, this check will actually execute during package build, so there's lower chance of regression.

Note that Darwin has no `podman-desktop` executable, so your `passhtru` test would fail on the platform.
