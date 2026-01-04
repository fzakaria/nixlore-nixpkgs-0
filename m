From: "corngood" <corngood@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] file: fix cross build for windows platforms
Date: Sun, 04 Jan 2026 19:02:09 +0000
Message-ID: <476283.c3708337868@nixpkgs.nixlore.dev>
In-Reply-To: <476283@nixpkgs.nixlore.dev>
References: <476283@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/476283#issuecomment-3708337868
X-GitHub-Login: corngood
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Another way to approach this would be to set `FILE_COMPILE` to `buildPackages.file` explicitly.  I'm not actually sure why `file` is in `nativeBuildInputs` for cross.  Isn't it in all stdenvs?  It works without it from linux. 


That would look like:

```patch
diff --git a/pkgs/tools/misc/file/default.nix b/pkgs/tools/misc/file/default.nix
index c96214519966..dcc03de36b3f 100644
--- a/pkgs/tools/misc/file/default.nix
+++ b/pkgs/tools/misc/file/default.nix
@@ -2,7 +2,7 @@
   lib,
   stdenv,
   fetchurl,
-  file,
+  buildPackages,
   zlib,
   libgnurx,
   updateAutotoolsGnuConfigScriptsHook,
@@ -51,14 +51,15 @@ stdenv.mkDerivation (finalAttrs: {
 
   nativeBuildInputs = [
     updateAutotoolsGnuConfigScriptsHook
-  ]
-  ++ lib.optional (stdenv.hostPlatform != stdenv.buildPlatform) file;
+  ];
   buildInputs = [ zlib ] ++ lib.optional stdenv.hostPlatform.isMinGW libgnurx;
 
   # https://bugs.astron.com/view.php?id=382
   doCheck = !stdenv.buildPlatform.isMusl;
 
-  makeFlags = lib.optional stdenv.hostPlatform.isWindows "FILE_COMPILE=file";
+  makeFlags = lib.optional (
+    !lib.systems.equals stdenv.hostPlatform stdenv.buildPlatform
+  ) "FILE_COMPILE=${lib.getExe buildPackages.file}${stdenv.buildPlatform.extensions.executable}";
 
   passthru.tests.pkg-config = testers.testMetaPkgConfig finalAttrs.finalPackage;
 
```
