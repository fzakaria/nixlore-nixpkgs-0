From: "matdibu" <matdibu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_Update_Request:_pkl_0.29.1_=E2=86=92_0.30.0?=
Date: Tue, 20 Jan 2026 09:57:49 +0000
Message-ID: <462850.c3771999919@nixpkgs.nixlore.dev>
In-Reply-To: <462850@nixpkgs.nixlore.dev>
References: <462850@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/462850#issuecomment-3771999919
X-GitHub-Login: matdibu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

disclaimer: I don't know java et al

I've also tried to update pkl, but I ran into the same error

for reference, I ran:

```shellsession
nix-shell maintainers/scripts/update.nix --argstr package pkl
$(nix-build -A pkl.mitmCache.updateScript)
```

and I tried to update gradle in the hopes that that would fix it

this is the diff
```patch
diff --git a/pkgs/by-name/pk/pkl/package.nix b/pkgs/by-name/pk/pkl/package.nix
index af961ce14aef..8a5e8b30d115 100644
--- a/pkgs/by-name/pk/pkl/package.nix
+++ b/pkgs/by-name/pk/pkl/package.nix
@@ -2,7 +2,7 @@
   stdenv,
   lib,
   fetchFromGitHub,
-  gradle,
+  gradle_9,
   temurin-bin-21,
   kotlin,
   nix-update-script,
@@ -12,18 +12,18 @@
 }:
 let
   jdk = temurin-bin-21;
-  gradleOverlay = gradle.override { java = jdk; };
+  gradleOverlay = gradle_9.override { java = jdk; };
   kotlinOverlay = kotlin.override { jre = jdk; };
 in
 stdenv.mkDerivation (finalAttrs: {
   pname = "pkl";
-  version = "0.29.1";
+  version = "0.30.2";
 
   src = fetchFromGitHub {
     owner = "apple";
     repo = "pkl";
     tag = finalAttrs.version;
-    hash = "sha256-vel4Il/muHd4wqV5tfMPwBHoxgei8vPcnk2kS2/XG3I=";
+    hash = "sha256-lS462Gl2W1aA+MJRUzcCtB5HQQaenVXVM0PvEJ8wgyI=";
     leaveDotGit = true;
     postFetch = ''
       pushd $out
@@ -34,7 +34,7 @@ stdenv.mkDerivation (finalAttrs: {
   };
 
   patches = [
-    (replaceVars ./fix_kotlin_classpath.patch { gradle = gradle.unwrapped; })
+    (replaceVars ./fix_kotlin_classpath.patch { gradle = gradle_9.unwrapped; })
     ./disable_gradle_codegen_tests.patch
     ./disable_bad_tests.patch
   ];
@@ -47,7 +47,7 @@ stdenv.mkDerivation (finalAttrs: {
     installShellFiles
   ];
 
-  mitmCache = gradle.fetchDeps {
+  mitmCache = gradle_9.fetchDeps {
     inherit (finalAttrs) pname;
     data = ./deps.json;
   };
```

hopefully someone with more experience can chime in
