From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] file: fix cross build for windows platforms
Date: Mon, 05 Jan 2026 08:37:33 +0000
Message-ID: <476283.c3709433476@nixpkgs.nixlore.dev>
In-Reply-To: <476283@nixpkgs.nixlore.dev>
References: <476283@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/476283#issuecomment-3709433476
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think that the ideal diff should be:

```diff
diff --git i/pkgs/tools/misc/file/default.nix w/pkgs/tools/misc/file/default.nix
index c96214519966..59d7960bda4e 100644
--- i/pkgs/tools/misc/file/default.nix
+++ w/pkgs/tools/misc/file/default.nix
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
+    stdenv.hostPlatform != stdenv.buildPlatform
+  ) "FILE_COMPILE=${lib.getExe buildPackages.file}";
 
   passthru.tests.pkg-config = testers.testMetaPkgConfig finalAttrs.finalPackage;
 
```

And in a separate commit, `lib.getExe` should be modified such that for windows platforms the `stdenv.buildPlatform.extensions.executable` extension will be appended automatically.
