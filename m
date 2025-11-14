From: "OPNA2608" <OPNA2608@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] use: init at 7.5.0
Date: Fri, 14 Nov 2025 15:28:19 +0000
Message-ID: <460059.rc2527905699@nixpkgs.nixlore.dev>
In-Reply-To: <460059.rc2525071670@nixpkgs.nixlore.dev>
References: <460059@nixpkgs.nixlore.dev> <460059.rc2525071670@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/460059#discussion_r2527905699
X-GitHub-Login: OPNA2608
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/us/use/package.nix b/pkgs/by-name/us/use/package.nix
> @@ -0,0 +1,66 @@
> [...]
> +    runHook postInstall
> +  '';
> +
> +  passthru = {
> +    tests.version = testers.testVersion {
> +      package = use;
> +      command = "use -V";
> +    };

Personally, I'm just more familiar with this approach, which is similar to how we check for pkg-config (and I think CMake) modules.

But I also think a reported version that differs from the `version` attribute shouldn't always cause the entire build to be thrown away - i.e. a user overriding attributes prolly doesn't really care about keeping the version attribute perfectly in sync. Maybe I'm just too used to programs not keeping their reported version numbers perfectly in sync with their release uploads…

```patch
diff --git a/pkgs/by-name/us/use/package.nix b/pkgs/by-name/us/use/package.nix
index 026e40dd8ca4..c91e6a6d061a 100644
--- a/pkgs/by-name/us/use/package.nix
+++ b/pkgs/by-name/us/use/package.nix
@@ -1,12 +1,14 @@
 {
+  stdenv,
   lib,
   fetchFromGitHub,
   gitUpdater,
-  testers,
   use,
   coreutils,
   jdk,
   makeWrapper,
   maven,
+  versionCheckHook,
 }:
 
 let
@@ -31,7 +33,10 @@ maven.buildMavenPackage rec {
 
   mvnHash = "sha256-rYOmlPSkUznx1rC9XjNC8TO6da3zYeseiu0O2No8Gxs=";
 
-  nativeBuildInputs = [ makeWrapper ];
+  nativeBuildInputs = [
+    makeWrapper
+    versionCheckHook
+  ];
 
   installPhase = ''
     runHook preInstall
@@ -40,16 +45,26 @@ maven.buildMavenPackage rec {
     mv use-${version} $out
 
     wrapProgram $out/bin/use \
       --prefix PATH : ${
         lib.makeBinPath [
           coreutils # dirname
           jdk'
         ]
       }
 
     runHook postInstall
   '';
 
+  # Don't try to run the tool unless we know that we can execute it
+  doInstallCheck = stdenv.buildPlatform.canExecute stdenv.hostPlatform;
+
+  # Start script looks up files relative to itself
+  versionCheckKeepEnvironment = [ "0" ];
+
+  # No traditional --help or --version flag
+  versionCheckProgramArg = "-V";
+
   passthru = {
-    tests.version = testers.testVersion {
-      package = use;
-      command = "use -V";
-    };
     updateScript = gitUpdater {
       rev-prefix = "v";
     };
```

Not sure if this is better or worse than the `testers.testVersion` approach…
(ignore the `coreutils` stuff, noticed that the startup script needs that)
