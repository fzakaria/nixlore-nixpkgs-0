From: "Hythera" <Hythera@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] fontconfig: add `doc` & `man` outputs
Date: Thu, 06 Aug 2026 00:17:47 +0000
Message-ID: <530122.c5198918627@nixpkgs.nixlore.dev>
In-Reply-To: <530122@nixpkgs.nixlore.dev>
References: <530122@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/530122#issuecomment-5198918627
X-GitHub-Login: Hythera
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Seems like there is already a patch upstream for the darwin error: https://gitlab.freedesktop.org/fontconfig/fontconfig/-/commit/c24472116967592c94a3be2c130adcc4e2750cf8.

Or a dirty patch.
```patch
diff --git a/pkgs/development/libraries/fontconfig/default.nix b/pkgs/development/libraries/fontconfig/default.nix
index 493e2080925e..95d4e263e0d4 100644
--- a/pkgs/development/libraries/fontconfig/default.nix
+++ b/pkgs/development/libraries/fontconfig/default.nix
@@ -55,6 +55,10 @@ stdenv.mkDerivation (finalAttrs: {
     # Test causes error without patch shebangs.
     patchShebangs doc/check-whitespace-in-args.py \
       doc/check-missing-doc.py
+  ''
+  + lib.optionalString stdenv.hotsPlatform.isDarwin ''
+    substituteInPlace src/fcint.h \
+      --replace-fail '#include <locale.h>' '#include <xlocale.h>
   '';
 
   configureFlags = [
   ```
