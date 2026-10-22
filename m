From: "raboof" <raboof@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Unreproducible Package: bcachefs-tools
Date: Thu, 22 Oct 2026 18:51:54 +0000
Message-ID: <458071.c6348705649@nixpkgs.nixlore.dev>
In-Reply-To: <458071@nixpkgs.nixlore.dev>
References: <458071@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/458071#issuecomment-6348705649
X-GitHub-Login: raboof
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@CathalMullan curious about:
```patch
diff --git a/pkgs/by-name/bc/bcachefs-tools/package.nix b/pkgs/by-name/bc/bcachefs-tools/package.nix
index 4cb9d898d00d..6f1416cd422f 100644
--- a/pkgs/by-name/bc/bcachefs-tools/package.nix
+++ b/pkgs/by-name/bc/bcachefs-tools/package.nix
@@ -2,6 +2,8 @@
   lib,
   stdenv,
   fetchFromGitHub,
+  patchelf,
+  fetchpatch,
   pkg-config,
   libuuid,
   libsodium,
@@ -30,6 +32,16 @@
   udevCheckHook,
 }:
 
+let
+  mypatchelf = patchelf.overrideAttrs {
+    patches = [
+      (fetchpatch {
+        url = "https://github.com/raboof/patchelf/commit/0aea84d2a3ceb91dc7101fc64607794bc87819b4.patch";
+        hash = "sha256-H1zVNct5YpshcKOxV7yw8JIAg+nft9j2sdjrxkV38sU=";
+      })
+    ];
+  };
+in
 stdenv.mkDerivation (finalAttrs: {
   pname = "bcachefs-tools";
   version = "1.39.7";
@@ -55,6 +67,7 @@ stdenv.mkDerivation (finalAttrs: {
   '';
 
   nativeBuildInputs = [
+    mypatchelf
     pkg-config
     cargo
     rustc
@@ -121,6 +134,10 @@ stdenv.mkDerivation (finalAttrs: {
   ];
   versionCheckProgramArg = "version";
 
+  preFixup = ''
+    export PATCHELF_DEBUG=true
+  '';
+
   postInstall = lib.optionalString (stdenv.buildPlatform.canExecute stdenv.hostPlatform) ''
     installShellCompletion --cmd bcachefs \
       --bash <($out/sbin/bcachefs completions bash) \
```
