From: "azuwis" <azuwis@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] aws-vault: 7.6.5 -> 7.7.9
Date: Thu, 13 Nov 2025 02:20:14 +0000
Message-ID: <460804.c3524846056@nixpkgs.nixlore.dev>
In-Reply-To: <460804@nixpkgs.nixlore.dev>
References: <460804@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/460804#issuecomment-3524846056
X-GitHub-Login: azuwis
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Since version [7.7.0](https://github.com/ByteNess/aws-vault/compare/v7.6.5...v7.7.0) I can't get this building on Darwin. I keep running into errors like
>
> ```
> error: unable to open output file '/homeless-shelter/.cache/clang/ModuleCache/O96FC9HB00Q9/Darwin-2FKJ18J5EDKYP.pcm': 'No such file or directory'
> cgo-builtin-prolog:1:10: fatal error: could not build module 'Darwin'
>     1 | #include <stddef.h>
> ```
This can be fixed by using `writableTmpDirAsHomeHook`:
``` diff
diff --git a/pkgs/by-name/aw/aws-vault/package.nix b/pkgs/by-name/aw/aws-vault/package.nix
index 09407fa95..60a8e79a3 100644
--- a/pkgs/by-name/aw/aws-vault/package.nix
+++ b/pkgs/by-name/aw/aws-vault/package.nix
@@ -4,6 +4,7 @@
   installShellFiles,
   lib,
   makeWrapper,
+  writableTmpDirAsHomeHook,
   stdenv,
   xdg-utils,
 }:
@@ -22,6 +23,7 @@ buildGoModule rec {
   nativeBuildInputs = [
     installShellFiles
     makeWrapper
+    writableTmpDirAsHomeHook
   ];
 
   postInstall = ''
```
