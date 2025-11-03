From: "phanirithvij" <phanirithvij@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] asciinema_3: 3.0.0 -> 3.0.1
Date: Mon, 03 Nov 2025 18:16:16 +0000
Message-ID: <455281.rc2487433164@nixpkgs.nixlore.dev>
In-Reply-To: <455281.rc2486809018@nixpkgs.nixlore.dev>
References: <455281@nixpkgs.nixlore.dev> <455281.rc2486809018@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/455281#discussion_r2487433164
X-GitHub-Login: phanirithvij
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/as/asciinema_3/package.nix b/pkgs/by-name/as/asciinema_3/package.nix
> @@ -7,64 +7,61 @@
> [...]
>  
> -    passthru = {
> -      tests.version = testers.testVersion {
> -        package = self;
> -        command = "asciinema --version";
> -      };
> +  passthru = {
> +    tests.version = testers.testVersion {

Yes for sure, we can do another PR but I thought it was a small enough change, also looking at the finalAttrs change which refactors the pr I thought I suggest one more small refactor.
Feel free to decide whether to accept it for this pr or I can open a new pr once this gets merged.
```diff
commit 033ccfacbca93948452270a61c0fd1af36dd1581
Author: phanirithvij <phanirithvij2000@gmail.com>
Date:   Mon Nov 3 23:26:03 2025 +0530

    asciinema_3: prefer versionCheckHook instead of testers.testVersion
    
    Signed-off-by: phanirithvij <phanirithvij2000@gmail.com>

diff --git a/pkgs/by-name/as/asciinema_3/package.nix b/pkgs/by-name/as/asciinema_3/package.nix
index d3a841bdbf30..f221e681ae3c 100644
--- a/pkgs/by-name/as/asciinema_3/package.nix
+++ b/pkgs/by-name/as/asciinema_3/package.nix
@@ -4,7 +4,7 @@
   installShellFiles,
   python3,
   rustPlatform,
-  testers,
+  versionCheckHook,
 }:
 
 rustPlatform.buildRustPackage (finalAttrs: {
@@ -23,7 +23,10 @@ rustPlatform.buildRustPackage (finalAttrs: {
 
   env.ASCIINEMA_GEN_DIR = "gendir";
 
-  nativeCheckInputs = [ python3 ];
+  nativeCheckInputs = [
+    python3
+    versionCheckHook
+  ];
   nativeBuildInputs = [ installShellFiles ];
 
   postInstall = ''
@@ -36,12 +39,8 @@ rustPlatform.buildRustPackage (finalAttrs: {
 
   strictDeps = true;
 
-  passthru = {
-    tests.version = testers.testVersion {
-      package = finalAttrs.finalPackage;
-      command = "asciinema --version";
-    };
-  };
+  doInstallCheck = true;
+  versionCheckProgramArg = "--version";
 
   meta = {
     homepage = "https://asciinema.org/";

```
Output
```log
...
asciinema> Running phase: installCheckPhase
asciinema> Executing versionCheckPhase
asciinema> Successfully managed to find version 3.0.1 in the output of the command /nix/store/z647drmb75zr97dhfc4bzi76li4cjb3n-asciinema-3.0.1/bin/asciinema --version
asciinema> asciinema 3.0.1
asciinema> Finished versionCheckPhase
```
