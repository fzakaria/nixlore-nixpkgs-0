From: "daylinmorgan" <daylinmorgan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] nim: huge refactor of packages
Date: Fri, 06 Mar 2026 17:29:37 +0000
Message-ID: <496960.rc2896985042@nixpkgs.nixlore.dev>
In-Reply-To: <496960.patch.d5f380690173@nixpkgs.nixlore.dev>
References: <496960@nixpkgs.nixlore.dev> <496960.patch.d5f380690173@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/496960#discussion_r2896985042
X-GitHub-Login: daylinmorgan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/build-nim-package.nix b/pkgs/build-support/build-nim-package.nix

nativeBuildInputs and depsBuildBuild need to be set in the finalOverride attrset as they were previously

I believe this is what's causing the current build failures by `nixpkgs-review`

```diff
index f775e78504..c59d176b55 100644
--- a/pkgs/build-support/build-nim-package.nix
+++ b/pkgs/build-support/build-nim-package.nix
@@ -15,14 +15,6 @@
     enableParallelBuilding = true;
     doCheck = true;
 
-    nativeBuildInputs = [
-      nim
-    ];
-
-    depsBuildBuild = [
-      nim_builder
-    ];
-
     configurePhase = ''
       runHook preConfigure
       export NIX_NIM_BUILD_INPUTS=''${pkgsHostTarget[@]} $NIX_NIM_BUILD_INPUTS
@@ -115,6 +107,8 @@
       finalOverride =
         {
           nimFlags ? [ ],
+          nativeBuildInputs ? [ ],
+          depsBuildBuild ? [ ],
           passthru ? { },
           ...
         }@args:
@@ -135,6 +129,8 @@
             { }
         )
         // {
+          nativeBuildInputs = [ nim ] ++ nativeBuildInputs;
+          depsBuildBuild = [ nim_builder ] ++ depsBuildBuild;
           nimFlags = lockFileNimFlags ++ nimFlags;
           passthru = passthru // {
 ```
